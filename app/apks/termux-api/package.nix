{
  mk-apk-package,
  lib,
  jdk21_headless,
  gradle_8_9,
  stdenv,
  fetchFromGitHub,
  nix-update,
  curl,
  writeShellScriptBin,
  writableTmpDirAsHomeHook,
  androidSdkBuilder,
}:
let
  appPackage =
    let
      androidSdk = androidSdkBuilder (s: [
        s.cmdline-tools-latest
        s.platform-tools
        s.platforms-android-35
        s.platforms-android-36
        s.build-tools-34-0-0
        s.build-tools-35-0-0
        s.build-tools-36-0-0
      ]);

      gradle = gradle_8_9;
      termuxSharedCommit = "8aca6dbbf475576bb2d0554041c047f279958b9e";
    in
    stdenv.mkDerivation (finalAttrs: {
      pname = "termux-api";
      version = "0.54.1";

      src = fetchFromGitHub {
        owner = "termux";
        repo = "termux-api";
        tag = "v${finalAttrs.version}";
        hash = "sha256-Pco5954nE4KUqwVj87Qbam4auOT8a5Uai9dQpBLRVME=";
      };

      postPatch = ''
        substituteInPlace app/build.gradle \
          --replace-fail \
            'implementation "com.termux.termux-app:termux-shared:${
              builtins.substring 0 10 termuxSharedCommit
            }"' \
            'implementation "com.termux.termux-app:termux-shared:${termuxSharedCommit}"'
      '';

      gradleBuildTask = ":app:assembleRelease";
      gradleUpdateTask = finalAttrs.gradleBuildTask;

      mitmCache = gradle.fetchDeps {
        inherit (finalAttrs) pname;
        pkg = finalAttrs.finalPackage;
        data = ./termux-api_deps.json;
        silent = false;
        useBwrap = false;
      };

      nativeBuildInputs = [
        gradle
        jdk21_headless
        writableTmpDirAsHomeHook
      ];

      env = {
        JAVA_HOME = jdk21_headless.passthru.home;
        ANDROID_HOME = "${androidSdk}/share/android-sdk";
        ANDROID_SDK_ROOT = "${androidSdk}/share/android-sdk";
        ANDROID_AAPT2_FROM_MAVEN_OVERRIDE = "${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2";
      };

      preConfigure = ''
        export ANDROID_USER_HOME="$HOME/.android"
        mkdir -p "$ANDROID_USER_HOME"
        echo "sdk.dir=${androidSdk}/share/android-sdk" > local.properties
      '';

      gradleFlags = [
        "-xlintVitalRelease"
        "-Dandroid.builder.sdkDownload=false"
        "-Dorg.gradle.java.installations.auto-download=false"
        "-Dorg.gradle.java.installations.paths=${jdk21_headless.passthru.home}"
        "-Dandroid.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2"
        "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2"
      ];

      installPhase = ''
        runHook preInstall
        apk_dir="app/build/outputs/apk/release"
        apk_name="$(sed -n 's/.*"outputFile"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$apk_dir/output-metadata.json" | head -n 1)"
        if [[ -z "$apk_name" || ! -f "$apk_dir/$apk_name" ]]; then
          apk_path="$(find "$apk_dir" -name "*.apk" | head -n 1)"
        else
          apk_path="$apk_dir/$apk_name"
        fi
        test -f "$apk_path"
        install -Dm644 "$apk_path" "$out/termux-api.apk"
        runHook postInstall
      '';

      passthru = {
        inherit (finalAttrs) mitmCache;
        updateScript = writeShellScriptBin "update-termux-api" ''
          set -euo pipefail
          package_attr=.#apk_termux-api
          package_file=app/apks/termux-api/package.nix
          fake_hash="${lib.fakeHash}"
          source ${../_shared/update-script-helpers.sh}
          ${lib.getExe nix-update} --flake --src-only apk_termux-api
          src="$(nix build "$package_attr.src" --no-link --print-out-paths)"
          short_commit="$(sed -n 's/.*implementation "com.termux.termux-app:termux-shared:\([0-9a-f]*\)".*/\1/p' "$src/app/build.gradle")"
          [[ "$short_commit" =~ ^[0-9a-f]{10}$ ]]
          commit="$(${lib.getExe curl} -fsSL "https://github.com/termux/termux-app/commit/$short_commit.patch" | awk 'NR == 1 { print $2 }')"
          [[ "$commit" =~ ^"$short_commit"[0-9a-f]{30}$ ]]
          old_commit="$(sed -n 's/^[[:space:]]*termuxSharedCommit = "\([0-9a-f]*\)";/\1/p' "$package_file")"
          replace_literal "$old_commit" "$commit"
          refresh_mitm_cache
        '';
      };

      meta = with lib; {
        sourceProvenance = with sourceTypes; [ fromSource ];
        description = "Termux add-on app exposing Android API to command line";
        homepage = "https://github.com/termux/termux-api";
        license = licenses.gpl3Only;
        platforms = platforms.unix;
      };
    });
in
mk-apk-package {
  inherit appPackage;
  mainApk = "termux-api.apk";
  signScriptName = "sign-termux-api";
  fdroid = {
    appId = "com.termux.api";
    metadataYml = ''
      Categories:
        - Development
      License: GPL-3.0-only
      WebSite: https://termux.com
      SourceCode: https://github.com/termux/termux-api
      IssueTracker: https://github.com/termux/termux-api/issues
      Changelog: https://github.com/termux/termux-api/releases
      Donate: https://termux.com/donate.html
      OpenCollective: Termux
      AutoName: Termux:API
      Summary: Termux add-on exposing Android API to command line
      Description: |-
        Termux:API is an add-on app for Termux that exposes Android device
        features and APIs (such as battery, camera, location, notifications,
        sensors, SMS, and clipboard) to command-line scripts.
    '';
  };
}
