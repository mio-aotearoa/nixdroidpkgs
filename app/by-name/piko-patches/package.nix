{
  lib,
  stdenv,
  fetchFromGitHub,
  gradle_9_9_4,
  jdk21_headless,
  androidSdkBuilder,
  writableTmpDirAsHomeHook,
  morphe-patches-gradle-plugin_1_3_4,
  morphe-patches-library-m2_2_2_0_dev_4,
  morphe-patches-library-m2_2_3_3,
  apktool-src,
  multidexlib2-src,
  morphe-patcher-src_2_9_1,
  nix-update-script,
}:
let
  androidSdk = androidSdkBuilder (s: [
    s.cmdline-tools-latest
    s.platform-tools
    s.platforms-android-33
    s.platforms-android-34
    s.platforms-android-35
    s.platforms-android-36
    s.platforms-android-37-0
    s.build-tools-34-0-0
    s.build-tools-35-0-0
    s.build-tools-36-0-0
    s.build-tools-37-0-0
  ]);

  gradle = gradle_9_9_4;

  morpheBytecode = fetchFromGitHub {
    owner = "crimera";
    repo = "morphe-bytecode";
    tag = "v0.1.5";
    hash = "sha256-tcxfknfZbGJOKRI9S21InXN/ckLSpRGg2std5E0yarA=";
  };

  pikoLibrary = fetchFromGitHub {
    owner = "crimera";
    repo = "piko-patches-library";
    tag = "v0.11.0-dev.2";
    hash = "sha256-vCOWrCVh/6IkRcJxegPhP0aizwTua0MDDZSW28gT1ZM=";
  };

in
stdenv.mkDerivation (finalAttrs: {
  pname = "piko-patches";
  version = "3.13.0";

  src = fetchFromGitHub {
    owner = "crimera";
    repo = "piko";
    name = "piko-patches-${finalAttrs.version}-source";
    tag = "v${finalAttrs.version}";
    hash = "sha256-6Pqi6QXmwBbouPafVIXhXVIvLuzKLfYcnDfBikqwGrs=";
  };

  sourceRoot = finalAttrs.src.name;

  env = {
    JAVA_HOME = jdk21_headless.passthru.home;
    ANDROID_HOME = "${androidSdk}/share/android-sdk";
    ANDROID_SDK_ROOT = "${androidSdk}/share/android-sdk";
    ANDROID_AAPT2_FROM_MAVEN_OVERRIDE = "${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2";
    MORPHE_PLUGIN_M2 = "${morphe-patches-gradle-plugin_1_3_4}";
    MORPHE_LIBRARY_M2 = "${morphe-patches-library-m2_2_3_3}";
  };

  postUnpack = ''
    export gradleInitScript=${./init-build.gradle}

    root="$PWD"
    cp -a ${morpheBytecode} "$root/morphe-bytecode"
    cp -a ${pikoLibrary} "$root/piko-patches-library"
    chmod -R u+w "$root/morphe-bytecode" "$root/piko-patches-library"
    for library in morphe-bytecode piko-patches-library; do
      substituteInPlace "$root/$library/settings.gradle.kts" \
        --replace-fail 'url = uri("https://maven.pkg.github.com/MorpheApp/registry")' \
                       'url = uri("file://${morphe-patches-library-m2_2_2_0_dev_4}")'
    done

    substituteInPlace "$root/piko-patches-library/settings.gradle.kts" \
      --replace-fail 'url = uri("https://maven.pkg.github.com/crimera/morphe-bytecode")' \
                     'url = uri("file://${morphe-patches-library-m2_2_3_3}")'
    # Compile the in-app code against the Morphe extension API that Piko packages.
    substituteInPlace "$root/piko-patches-library/extension/build.gradle.kts" \
      --replace-fail 'app.morphe:morphe-extensions-library:2.0.1-dev.1' \
                     'app.morphe:morphe-extensions-library:2.3.3'

    cp -a ${morphe-patcher-src_2_9_1} "$root/morphe-patcher"
    chmod -R u+w "$root/morphe-patcher"
    cp -a ${apktool-src} "$root/Apktool"
    chmod -R u+w "$root/Apktool"

    cp -a ${multidexlib2-src} "$root/multidexlib2"
    chmod -R u+w "$root/multidexlib2"

    patch -d "$sourceRoot" -p0 < ${./settings.gradle.kts.patch}

    if [ -d "$sourceRoot/extensions/shared/library" ]; then
        mv "$sourceRoot/extensions/shared/library" "$sourceRoot/extensions/shared/piko-library"
    fi

    while IFS= read -r -d "" file; do
      if grep -Fq 'project(":extensions:shared:library")' "$file"; then
        substituteInPlace "$file" \
          --replace-fail 'project(":extensions:shared:library")' 'project(":extensions:shared:piko-library")'
      fi
    done < <(find "$sourceRoot" -name "build.gradle.kts" -print0)
  '';

  mitmCache = gradle.fetchDeps {
    pname = "piko-patches";
    pkg = finalAttrs.finalPackage;
    data = ./piko-patches_deps.json;
    silent = false;
    useBwrap = false;
  };

  passthru = {
    inherit (finalAttrs) mitmCache;
    updateScript = nix-update-script {
      extraArgs = [
        "--flake"
        "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$"
      ];
    };
  };

  nativeBuildInputs = [
    gradle
    jdk21_headless
    writableTmpDirAsHomeHook
  ];

  preConfigure = ''
    export ANDROID_USER_HOME="$HOME/.android"
    mkdir -p "$ANDROID_USER_HOME"
    echo "sdk.dir=${androidSdk}/share/android-sdk" > local.properties
  '';

  gradleFlags = [
    "-Dorg.gradle.java.installations.auto-download=false"
    "-Dorg.gradle.java.installations.paths=${finalAttrs.env.JAVA_HOME}"
    "-Dmaven.repo.local=build/m2"
    "-Dandroid.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2"
    "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2"
  ];

  gradleBuildTask = "generatePatchesList";
  gradleUpdateTask = finalAttrs.gradleBuildTask;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out"
    install -Dm644 "patches/build/libs/patches-${finalAttrs.version}.mpp" \
      "$out/patches-${finalAttrs.version}.mpp"
    runHook postInstall
  '';

  meta = with lib; {
    description = "Piko Morphe patches for Twitter/X";
    homepage = "https://github.com/crimera/piko";
    license = licenses.gpl3Only;
    platforms = platforms.unix;
  };
})
