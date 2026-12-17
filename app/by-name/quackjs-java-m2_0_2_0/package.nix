{
  lib,
  stdenv,
  fetchFromGitHub,
  gradle_9_9_3,
  jdk21_headless,
  androidSdkBuilder,
  writableTmpDirAsHomeHook,
  nix-update,
  writeShellScriptBin,
}:
let
  androidSdk = androidSdkBuilder (s: [
    s.cmdline-tools-latest
    s.platform-tools
    s.platforms-android-36
    s.build-tools-36-0-0
  ]);

  gradle = gradle_9_9_3;
in
stdenv.mkDerivation (finalAttrs: {
  pname = "quackjs-java-m2";
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "MorpheApp";
    repo = "quackjs-java";
    tag = "v${finalAttrs.version}";
    hash = "sha256-mguWEf2z1XYELn+sPz8ASTH9XVIkh4aYkiTwryWtW2I=";
  };

  gradleBuildTask = "publishToMavenLocal";
  gradleUpdateTask = "buildEnvironment ${finalAttrs.gradleBuildTask}";

  mitmCache = gradle.fetchDeps {
    pname = "quackjs-java";
    attrPath = "quackjs-java-m2_0_2_0";
    pkg = finalAttrs.finalPackage;
    data = ./quackjs-java_deps.json;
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
    gradleFlagsArray+=("-Dmaven.repo.local=$HOME/.m2/repository")
  '';

  gradleFlags = [
    "-Dorg.gradle.java.installations.auto-download=false"
    "-Dorg.gradle.java.installations.paths=${finalAttrs.env.JAVA_HOME}"
    "-Dandroid.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2"
    "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2"
  ];

  installPhase = ''
    runHook preInstall
    mkdir -p "$out"
    mv "$HOME/.m2/repository/"* "$out/"
    runHook postInstall
  '';

  passthru = {
    inherit (finalAttrs) mitmCache;
    updateScript = writeShellScriptBin "update-quackjs-java-m2" ''
      set -euo pipefail

      ${lib.getExe nix-update} --flake --src-only "$@" quackjs-java-m2_0_2_0
      "$(nix build .#quackjs-java-m2_0_2_0.mitmCache.updateScript --no-link --print-out-paths)"
    '';
  };

  meta = with lib; {
    description = "QuackJS Java pre-built to local maven repo";
    homepage = "https://github.com/MorpheApp/quackjs-java";
    license = licenses.gpl3Only;
    platforms = platforms.unix;
  };
})
