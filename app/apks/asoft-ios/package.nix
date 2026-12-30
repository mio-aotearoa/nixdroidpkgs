{
  mk-apk-package,
  lib,
  jdk17_headless,
  gradle_9_3_1,
  stdenv,
  fetchFromGitHub,
  fetchgit,
  fetchurl,
  unzip,
  runCommand,
  meson,
  ninja,
  python3,
  writableTmpDirAsHomeHook,
  androidSdkBuilder,
  writeShellScriptBin,
  nix-update,
}:
let
  version = "0.2.2";

  # Upstream ships prebuilt iOS engine/helper libraries and the rooted runtime
  # outside git. Reuse the matching release APK as a fixed-output source for
  # those binaries; Java/CMake still build from tag. updateScript refreshes this
  # hash via passthru.updateDeps after nix-update.
  prebuiltsApk = fetchurl {
    url = "https://github.com/alpersamur3/asoft-ios-android/releases/download/v${version}/ASoftware-iOS-Android-${version}.apk";
    hash = "sha256-0AR6N2vvgKOHVOBdHP3ryAZRdYNG2WFVeNVHXkHdMk4=";
  };

  androidSdk = androidSdkBuilder (s: [
    s.cmdline-tools-latest
    s.platform-tools
    s.platforms-android-35
    s.platforms-android-36
    s.build-tools-35-0-0
    s.build-tools-36-0-0
    s.ndk-29-0-14206865
    s.cmake-3-22-1
  ]);

  gradle = gradle_9_3_1;
  androidSdkRoot = "${androidSdk}/share/android-sdk";
  ndkVersion = "29.0.14206865";
  aapt2 = "${androidSdkRoot}/build-tools/36.0.0/aapt2";
  jdkHome = jdk17_headless.passthru.home;

  # dav1d static library for the AV1 boot video decoder (git-ignored upstream;
  # tools/build-dav1d.sh builds it from the 1.5.1 tag with the Android NDK).
  dav1dSrc = fetchgit {
    url = "https://code.videolan.org/videolan/dav1d.git";
    tag = "1.5.1";
    hash = "sha256-qcs9QoZ/uWEQ8l1ChZ8nYctZnnWJ0VvCw1q2rEktC9g=";
  };

  dav1d =
    runCommand "dav1d-android-arm64-1.5.1"
      {
        nativeBuildInputs = [
          meson
          ninja
          python3
        ];
      }
      ''
        export BIN=$(echo ${androidSdkRoot}/ndk/${ndkVersion}/toolchains/llvm/prebuilt/*/bin)
        cp -r ${dav1dSrc} source
        chmod -R u+w source
        cat > android-arm64.txt <<EOF
        [binaries]
        c = '$BIN/aarch64-linux-android29-clang'
        ar = '$BIN/llvm-ar'
        strip = '$BIN/llvm-strip'

        [host_machine]
        system = 'android'
        cpu_family = 'aarch64'
        cpu = 'armv8-a'
        endian = 'little'
        EOF
        meson setup build source \
          --cross-file android-arm64.txt \
          -Dbitdepths=8 -Denable_tools=false -Denable_tests=false \
          -Denable_examples=false -Ddefault_library=static \
          -Dbuildtype=release -Dstrip=true -Denable_asm=false \
          --prefix=$out --libdir=lib
        ninja -C build install
      '';

  appPackage = stdenv.mkDerivation (finalAttrs: {
    pname = "asoft-ios";
    inherit version;

    src = fetchFromGitHub {
      owner = "alpersamur3";
      repo = "asoft-ios-android";
      tag = "v${finalAttrs.version}";
      hash = "sha256-Tg5vFb83ACfZFtoZZV2pYc7o78vIy39+xUQH3MirZrM=";
    };

    gradleBuildTask = ":app:assembleRelease";
    gradleUpdateTask = finalAttrs.gradleBuildTask;

    mitmCache = gradle.fetchDeps {
      inherit (finalAttrs) pname;
      pkg = finalAttrs.finalPackage;
      data = ./asoft-ios_deps.json;
      silent = false;
      useBwrap = false;
    };

    nativeBuildInputs = [
      androidSdk
      gradle
      jdk17_headless
      unzip
      writableTmpDirAsHomeHook
    ];

    env = {
      JAVA_HOME = jdkHome;
      ANDROID_HOME = androidSdkRoot;
      ANDROID_SDK_ROOT = androidSdkRoot;
      ANDROID_NDK_HOME = "${androidSdkRoot}/ndk/${ndkVersion}";
      ANDROID_NDK_ROOT = "${androidSdkRoot}/ndk/${ndkVersion}";
      ANDROID_AAPT2_FROM_MAVEN_OVERRIDE = aapt2;
    };

    postPatch = ''
      # Upstream pins a Windows Android Studio JBR path.
      substituteInPlace gradle.properties \
        --replace-fail 'org.gradle.java.home=C:\\Program Files\\Android\\Android Studio\\jbr' ""

      substituteInPlace app/build.gradle \
        --replace-fail "ndkVersion '29.0.13846066'" "ndkVersion '${ndkVersion}'"
    '';

    preConfigure = ''
      export ANDROID_USER_HOME="$HOME/.android"
      if [ -z "''${GRADLE_USER_HOME:-}" ]; then
        export GRADLE_USER_HOME="$HOME/.gradle"
      fi
      mkdir -p "$ANDROID_USER_HOME" "$GRADLE_USER_HOME"
      echo "sdk.dir=${androidSdkRoot}" > local.properties
      echo "cmake.dir=${androidSdkRoot}/cmake/3.22.1" >> local.properties

      # iOS 27 engine/helpers, the setup tool, and the rooted runtime are
      # gitignored; extract them from the same-version release APK.
      extract="$(mktemp -d)"
      unzip -q ${prebuiltsApk} \
        'lib/arm64-v8a/libxnuhost.so' \
        'lib/arm64-v8a/liboneiosaudio.so' \
        'lib/arm64-v8a/libasoftgpuhost.so' \
        'lib/arm64-v8a/libioslog.so' \
        'lib/arm64-v8a/libasoftsetup.so' \
        'lib/arm64-v8a/liboneiosdisplay.so' \
        'lib/arm64-v8a/liboneios-display.so' \
        'lib/arm64-v8a/liboneioscamera.so' \
        'assets/rooted-runtime/*' \
        -d "$extract"

      mkdir -p app/src/oneios/jniLibs/arm64-v8a app/src/oneios/assets/rooted-runtime
      mv "$extract"/lib/arm64-v8a/*.so app/src/oneios/jniLibs/arm64-v8a/
      mv "$extract"/assets/rooted-runtime/* app/src/oneios/assets/rooted-runtime/

      # The setup plans and recipe scripts are copied from the tracked setup/ dir.
      rm -rf app/src/main/assets/setup
      mkdir -p app/src/main/assets/setup/phone/jobs app/src/main/assets/setup/phone/vision
      cp setup/*.json app/src/main/assets/setup/
      cp setup/phone/jobs/*.sh app/src/main/assets/setup/phone/jobs/
      cp setup/phone/vision/apple-root-ca.pem app/src/main/assets/setup/phone/vision/
      cp -r setup/phone/vision/seed-extra app/src/main/assets/setup/phone/vision/

      # dav1d static library for the AV1 boot video decoder.
      mkdir -p app/src/main/cpp/bootvideo/dav1d/arm64-v8a
      cp -r ${dav1d}/include ${dav1d}/lib/libdav1d.a app/src/main/cpp/bootvideo/dav1d/arm64-v8a/

      chmod -R u+w app/src/oneios app/src/main/assets app/src/main/cpp/bootvideo/dav1d
      rm -rf "$extract"
    '';

    gradleFlags = [
      "--no-daemon"
      "-Dorg.gradle.java.home=${jdkHome}"
      "-Dorg.gradle.java.installations.auto-download=false"
      "-Dorg.gradle.java.installations.paths=${jdkHome}"
      "-Dandroid.aapt2FromMavenOverride=${aapt2}"
      "-Dorg.gradle.project.android.aapt2FromMavenOverride=${aapt2}"
    ];

    installPhase = ''
      runHook preInstall
      apk_path=""
      for candidate in \
        app/build/outputs/apk/release/app-release-unsigned.apk \
        app/build/outputs/apk/release/app-release.apk; do
        if [ -f "$candidate" ]; then
          apk_path="$candidate"
          break
        fi
      done
      test -n "$apk_path"
      install -Dm644 "$apk_path" "$out/asoft-ios.apk"
      runHook postInstall
    '';

    passthru = {
      inherit prebuiltsApk;
      updateDeps = [ "prebuiltsApk" ];
      updateScript = writeShellScriptBin "update-asoft-ios" ''
        set -euo pipefail

        package_file="app/apks/asoft-ios/package.nix"
        package_attr=".#apk_asoft-ios"
        fake_hash="${lib.fakeHash}"

        . "${../_shared/update-script-helpers.sh}"

        ${lib.getExe nix-update} --flake --src-only --version-regex='^v?([0-9]+\.[0-9]+\.[0-9]+(?:\.[0-9]+)?)$' apk_asoft-ios

        refresh_update_deps ${lib.concatStringsSep " " finalAttrs.passthru.updateDeps}

        refresh_mitm_cache
      '';
    };

    meta = with lib; {
      sourceProvenance = with sourceTypes; [
        fromSource
        binaryNativeCode
      ];
      description = "Run iOS, macOS and watchOS in an Android app";
      homepage = "https://github.com/alpersamur3/asoft-ios-android";
      license = licenses.mit;
      platforms = platforms.unix;
    };
  });
in
mk-apk-package {
  inherit appPackage;
  mainApk = "asoft-ios.apk";
  signScriptName = "sign-asoft-ios";
  fdroid = {
    appId = "com.asoft.ios";
    metadataYml = ''
      AntiFeatures:
        NonFreeNet:
          en-US: Downloads iOS images and related files from Apple and GitHub during setup.
      Categories:
        - System
      License: MIT
      SourceCode: https://github.com/alpersamur3/asoft-ios-android
      IssueTracker: https://github.com/alpersamur3/asoft-ios-android/issues
      Changelog: https://github.com/alpersamur3/asoft-ios-android/releases
      AutoName: ASoftware iOS
      Summary: iOS, macOS and watchOS on stock Android
      Description: |-
        ASoftware iOS for Android runs iOS 27 and macOS on the phone itself.
        It also runs watchOS and iOS 16, and experiments: iOS 7, iPhone Duo
        and visionOS. The app runs as a program on Android's own Linux kernel
        and contains no Apple files.
        The app Java and CMake natives are built from the v${version} tag;
        iOS engine/helper libraries and the rooted runtime come from the
        matching upstream release APK (those binaries are not in git).
    '';
  };
}
