{
  androidSdkBuilder,
  buildGradlePackage,
  cargo-ndk,
  fetchFromGitHub,
  gradle_9_9_2,
  jdk21_headless,
  lib,
  mk-apk-package,
  rust-bin,
  rustPlatform,
  writableTmpDirAsHomeHook,
}:
let
  version = "0.1.6";
  src = fetchFromGitHub {
    owner = "thtbee";
    repo = "nectarlink";
    tag = "v${version}";
    hash = "sha256-l/b7qZDpR5wkKxbVCbGdbKed4CGbrKAdgsz6NIDdBoQ=";
  };

  androidSdk = androidSdkBuilder (s: [
    s.build-tools-36-0-0
    s.build-tools-37-0-0
    s.cmdline-tools-latest
    s.ndk-30-0-16248370
    s.platform-tools
    s.platforms-android-37-0
  ]);
  sdkRoot = "${androidSdk}/share/android-sdk";
  aapt2 = "${sdkRoot}/build-tools/37.0.0/aapt2";

  rustToolchain = rust-bin.stable."1.100.0".minimal.override {
    targets = [
      "aarch64-linux-android"
      "armv7-linux-androideabi"
    ];
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    pname = "nectarlink";
    inherit version src;
    hash = "sha256-YKW+XhgpWT65uPuG/JpeRzBKn2bYwIrWtHZF4lNSe40=";
  };

  appPackage = buildGradlePackage {
    pname = "nectarlink";
    inherit version src cargoDeps;
    gradle = gradle_9_9_2;
    buildJdk = jdk21_headless;
    lockFile = ./gradle.lock;

    nativeBuildInputs = [
      cargo-ndk
      jdk21_headless
      rustPlatform.cargoSetupHook
      rustToolchain
      writableTmpDirAsHomeHook
    ];

    dontCargoUseSystemLibs = true;

    postPatch = ''
      # The repository's signing script signs the release APK.
      substituteInPlace android/app/build.gradle.kts \
        --replace-fail 'signingConfig = if (keystore != null) signingConfigs.getByName("release") else signingConfigs.getByName("debug")' \
          'signingConfig = null'
    '';

    env = {
      JAVA_HOME = jdk21_headless.passthru.home;
      ANDROID_HOME = sdkRoot;
      ANDROID_SDK_ROOT = sdkRoot;
      ANDROID_AAPT2_FROM_MAVEN_OVERRIDE = aapt2;
      CARGO_NET_OFFLINE = "true";
    };

    postConfigure = ''
      cd android
    '';

    gradleFlags = [
      "-Dorg.gradle.java.installations.auto-download=false"
      "-Dorg.gradle.project.android.aapt2FromMavenOverride=${aapt2}"
      "-Pnectarlink.abis=arm64-v8a,armeabi-v7a"
    ];
    gradleBuildFlags = [ ":app:assembleRelease" ];

    installPhase = ''
      runHook preInstall
      mkdir -p "$out"
      mv app/build/outputs/apk/release/app-release-unsigned.apk "$out/nectarlink.apk"
      runHook postInstall
    '';

    passthru = { inherit androidSdk cargoDeps rustToolchain; };

    meta = {
      description = "Sync notifications, clipboard, files, and more between Android and desktop";
      homepage = "https://github.com/thtbee/nectarlink";
      license = with lib.licenses; [
        gpl3Plus
        mpl20
      ];
      sourceProvenance = [ lib.sourceTypes.fromSource ];
      platforms = [ "x86_64-linux" ];
    };
  };
in
mk-apk-package {
  inherit appPackage;
  mainApk = "nectarlink.apk";
  signScriptName = "sign-nectarlink";
  fdroid = {
    appId = "app.nectarlink";
    metadataYml = ''
      Categories:
        - Connectivity
        - File Transfer
      License: GPL-3.0-or-later
      SourceCode: https://github.com/thtbee/nectarlink
      IssueTracker: https://github.com/thtbee/nectarlink/issues
      AutoName: NectarLink
      Summary: Connect your Android phone to your computer
      Description: |-
        Sync notifications, messages, calls, clipboard, and files between your
        phone and computer over an end-to-end encrypted connection.
    '';
  };
}
