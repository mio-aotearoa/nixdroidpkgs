{
  mk-apk-package,
  lib,
  stdenv,
  fetchurl,
  unzip,
  patchelf,
  upx,
  zlib,
  jdk17_headless,
  dotnet-sdk_10,
  androidSdkBuilder,
  writableTmpDirAsHomeHook,
  inputs,
}:
let
  androidSdk = androidSdkBuilder (s: [
    s.cmdline-tools-latest
    s.platform-tools
    s.platforms-android-36
    s.build-tools-36-0-0
  ]);

  workloadManifest = lib.importJSON ./android-workload-packs.json;
  hostSystem = stdenv.hostPlatform.system;
  workloadPacks =
    workloadManifest.common
    ++ (workloadManifest.${hostSystem}
      or (throw "apk_tae: unsupported host system ${hostSystem} for .NET Android workload")
    );

  fetchWorkloadPack =
    {
      pname,
      version,
      hash,
    }:
    let
      lowerName = lib.toLower pname;
      lowerVersion = lib.toLower version;
    in
    {
      inherit pname version;
      nupkg = fetchurl {
        name = "${pname}.${version}.nupkg";
        url = "https://api.nuget.org/v3-flatcontainer/${lowerName}/${lowerVersion}/${lowerName}.${lowerVersion}.nupkg";
        inherit hash;
      };
    };

  fetchedWorkloadPacks = map fetchWorkloadPack workloadPacks;

  hostLibPath = lib.makeLibraryPath [
    stdenv.cc.cc.lib
    zlib
  ];

  androidWorkload = stdenv.mkDerivation {
    pname = "dotnet-android-workload";
    version = "36.1.2-net10.0.15";
    dontUnpack = true;
    dontStrip = true;
    dontPatchELF = true;

    nativeBuildInputs = [
      unzip
    ]
    ++ lib.optionals stdenv.hostPlatform.isLinux [
      patchelf
      upx
    ];

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/packs"
      ${lib.concatMapStringsSep "\n" (pack: ''
        dest="$out/packs/${pack.pname}/${pack.version}"
        mkdir -p "$dest"
        unzip -qq "${pack.nupkg}" -d "$dest"
      '') fetchedWorkloadPacks}

      # NuGet packs do not preserve Unix executable bits for host build tools.
      make_host_tools_executable() {
        local dir="$1"
        [ -d "$dir" ] || return 0
        find "$dir" -type f \
          ! -name '*.so' ! -name '*.so.*' ! -name '*.dylib' ! -name '*.dll' \
          ! -name '*.config' ! -name '*.xml' ! -name '*.txt' \
          -exec chmod +x {} +
      }

      for sdk_tools in "$out"/packs/Microsoft.Android.Sdk.*/*/tools/Linux "$out"/packs/Microsoft.Android.Sdk.*/*/tools/Darwin; do
        make_host_tools_executable "$sdk_tools"
      done
      for aot_tools in "$out"/packs/Microsoft.NETCore.App.Runtime.AOT.*.Cross.*/*/tools; do
        make_host_tools_executable "$aot_tools"
      done

      ${lib.optionalString stdenv.hostPlatform.isLinux ''
        # Patch only Linux host build tools (never Android target .so libraries).
        patch_host_tools() {
          local dir="$1"
          [ -d "$dir" ] || return 0
          patchShebangs "$dir"
          while IFS= read -r -d "" f; do
            local interp
            if interp="$(patchelf --print-interpreter "$f" 2>/dev/null)" && [ -n "$interp" ]; then
              chmod u+w "$f"
              patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" "$f"
              patchelf --add-rpath "${hostLibPath}" "$f"
            fi
          done < <(find "$dir" -type f -print0)
        }

        for sdk_tools in "$out"/packs/Microsoft.Android.Sdk.Linux/*/tools/Linux; do
          if [ -f "$sdk_tools/binutils/bin/as" ]; then
            chmod u+w "$sdk_tools/binutils/bin/as"
            upx -d "$sdk_tools/binutils/bin/as"
          fi
          patch_host_tools "$sdk_tools"
        done
        for aot_tools in "$out"/packs/Microsoft.NETCore.App.Runtime.AOT.*.Cross.*/*/tools; do
          patch_host_tools "$aot_tools"
        done
      ''}

      runHook postInstall
    '';
  };

  sdkVersionParts = lib.splitVersion dotnet-sdk_10.version;
  sdkFeatureBand = "${builtins.elemAt sdkVersionParts 0}.${builtins.elemAt sdkVersionParts 1}.${
    builtins.substring 0 1 (builtins.elemAt sdkVersionParts 2)
  }00";

  appPackage = stdenv.mkDerivation {
    pname = "tae";
    version = "0.1.1";

    src = inputs.tae.inputs.soft-color-calibrator;

    patches = [
      "${inputs.tae}/patches/softcal-android-tae.patch"
    ];

    nativeBuildInputs = [
      dotnet-sdk_10
      jdk17_headless
      androidSdk
      writableTmpDirAsHomeHook
    ];

    buildInputs = dotnet-sdk_10.packages;

    env = {
      JAVA_HOME = jdk17_headless.passthru.home;
      ANDROID_HOME = "${androidSdk}/share/android-sdk";
      ANDROID_SDK_ROOT = "${androidSdk}/share/android-sdk";
      DOTNET_CLI_TELEMETRY_OPTOUT = "1";
      DOTNET_SKIP_FIRST_TIME_EXPERIENCE = "1";
      DOTNET_NOLOGO = "1";
    };

    configurePhase = ''
      runHook preConfigure

      export USERPROFILE="$PWD/build-out"
      mkdir -p "$USERPROFILE"

      # Register the pre-fetched .NET Android workload in the user-local workload root.
      # Copy instead of symlinking so copied framework DLLs are writable (ILLink copies
      # unchanged assemblies preserving file mode, and GenerateJavaStubs/Mono.Cecil
      # opens linked assemblies read-write).
      mkdir -p "$HOME/.dotnet/metadata/workloads/${sdkFeatureBand}/InstalledWorkloads"
      cp -r "${androidWorkload}/packs" "$HOME/.dotnet/packs"
      chmod -R u+w "$HOME/.dotnet/packs"
      touch "$HOME/.dotnet/metadata/workloads/${sdkFeatureBand}/InstalledWorkloads/android"

      # Mirror into $USERPROFILE/.dotnet because MSBuild/dotnet may resolve
      # SpecialFolder.UserProfile from USERPROFILE when set.
      mkdir -p "$USERPROFILE/.dotnet"
      ln -sfn "$HOME/.dotnet/packs" "$USERPROFILE/.dotnet/packs"
      ln -sfn "$HOME/.dotnet/metadata" "$USERPROFILE/.dotnet/metadata"

      runHook postConfigure
    '';

    buildPhase = ''
      runHook preBuild

      dotnet build src/SoftCal.Phone/SoftCal.Phone.csproj \
        -c Release \
        -p:AndroidSdkDirectory="${androidSdk}/share/android-sdk" \
        -p:JavaSdkDirectory="${jdk17_headless.passthru.home}" \
        -p:AndroidPackageFormats=apk \
        -p:UseDefaultPublishRuntimeIdentifier=false

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      mkdir -p "$out"
      mv "$USERPROFILE/Android/build/SoftCal.Phone/bin/Release/net10.0-android/com.softcal.app.apk" \
        "$out/SoftCalCamera.apk"

      runHook postInstall
    '';

    meta = with lib; {
      sourceProvenance = with sourceTypes; [ fromSource ];
      description = "SoftCal Camera (tae patched) Android display calibration probe";
      homepage = "https://github.com/mio-aotearoa/tae";
      license = licenses.gpl3Plus;
      platforms = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
    };
  };
in
mk-apk-package {
  inherit appPackage;
  mainApk = "SoftCalCamera.apk";
  signScriptName = "sign-tae";
  fdroid = {
    appId = "com.softcal.app";
    metadataYml = ''
      Categories:
        - System
      License: GPL-3.0-or-later
      SourceCode: https://github.com/mio-aotearoa/tae
      IssueTracker: https://github.com/mio-aotearoa/tae/issues
      AutoName: SoftCal Camera (tae)
      Summary: Android camera probe for tae display calibration
      Description: |-
        Patched SoftCal Camera Android app from tae. Supports linking a phone
        camera to SoftCal on PC as well as the tae HTTP measurement server
        (:8766) and on-phone Case 1 (sequential) and Case 2 (simultaneous
        dual-screen) white-point matching.
    '';
  };
}
