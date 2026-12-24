{
  lib,
  fetchFromGitHub,
  mk-apk-package,
  buildGradlePackage,
  androidSdkBuilder,
  gradle_9_8_1,
  jdk21_headless,
  nix-update,
  writeShellScriptBin,
  writableTmpDirAsHomeHook,
}:
let
  version = "3.4.1";
  src = fetchFromGitHub {
    owner = "InukaAsith";
    repo = "TwinDesk";
    tag = "v${version}";
    hash = "sha256-93CfMD4i61M+GYijba9WS161gksfdLdVKulZtk3Shek=";
  };

  androidSdk = androidSdkBuilder (s: [
    s.cmdline-tools-latest
    s.platform-tools
    s.platforms-android-37-0
    s.build-tools-36-0-0
    s.build-tools-37-0-0
  ]);
  sdkDir = "${androidSdk}/share/android-sdk";
  aapt2 = "${sdkDir}/build-tools/37.0.0/aapt2";

  appPackage = buildGradlePackage {
    pname = "twindesk";
    inherit version src;
    sourceRoot = "${src.name}/android";
    patches = [ ./unsigned-release.patch ];

    gradle = gradle_9_8_1;
    buildJdk = jdk21_headless;
    lockFile = ./gradle.lock;
    gradleBuildFlags = ":app:assembleFdroidRelease";

    nativeBuildInputs = [
      androidSdk
      gradle_9_8_1
      jdk21_headless
      writableTmpDirAsHomeHook
    ];

    env = {
      ANDROID_HOME = sdkDir;
      ANDROID_SDK_ROOT = sdkDir;
      ANDROID_AAPT2_FROM_MAVEN_OVERRIDE = aapt2;
    };

    gradleFlags = [
      "-Dorg.gradle.java.home=${jdk21_headless.passthru.home}"
      "-Dorg.gradle.java.installations.auto-download=false"
      "-Dandroid.aapt2FromMavenOverride=${aapt2}"
      "-Dorg.gradle.project.android.aapt2FromMavenOverride=${aapt2}"
    ];

    preConfigure = ''
      export ANDROID_USER_HOME="$HOME/.android"
      mkdir -p "$ANDROID_USER_HOME"
    '';

    installPhase = ''
      runHook preInstall
      mkdir -p "$out"
      mv app/build/outputs/apk/fdroid/release/app-fdroid-release-unsigned.apk "$out/twindesk.apk"
      runHook postInstall
    '';

    passthru = {
      inherit androidSdk;
      updateScript = writeShellScriptBin "update-twindesk" ''
        set -euo pipefail

        package_file="app/apks/twindesk/package.nix"
        package_attr=".#apk_twindesk"
        fake_hash="${lib.fakeHash}"
        . "${../_shared/update-script-helpers.sh}"
        ${lib.getExe nix-update} --flake --src-only "$@" apk_twindesk
        refresh_gradle_lock ${gradle_9_8_1.version} app/apks/twindesk/gradle.lock android
      '';
    };

    meta = {
      description = "Share screens, input, files, and notifications between devices";
      homepage = "https://github.com/InukaAsith/TwinDesk";
      license = lib.licenses.gpl3Only;
      sourceProvenance = [ lib.sourceTypes.fromSource ];
      platforms = lib.platforms.unix;
    };
  };
in
mk-apk-package {
  inherit appPackage;
  mainApk = "twindesk.apk";
  signScriptName = "sign-twindesk";
  fdroid = {
    appId = "com.twindesk.android";
    metadataYml = ''
      Categories:
        - Connectivity
        - System
      License: GPL-3.0-only
      WebSite: https://twin-desk.vercel.app
      SourceCode: https://github.com/InukaAsith/TwinDesk
      IssueTracker: https://github.com/InukaAsith/TwinDesk/issues
      AutoName: TwinDesk
      Summary: Share screens, input, files, and notifications between devices
    '';
  };
}
