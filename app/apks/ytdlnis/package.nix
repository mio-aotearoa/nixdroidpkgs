{
  mk-apk-package,
  lib,
  jdk21_headless,
  gradle_8_13,
  stdenv,
  fetchFromGitHub,

  writableTmpDirAsHomeHook,
  androidSdkBuilder,
  writeShellScriptBin,
  nix-update,
}:
let
  version = "1.9.2";

  src = fetchFromGitHub {
    owner = "deniscerri";
    repo = "ytdlnis";
    tag = "v${version}";
    hash = "sha256-tsHGLuTYKJfUlf6VXPAV15jCr2LQpgwm5ul2pnATMU0=";
  };

  appPackage =
    let
      androidSdk = androidSdkBuilder (s: [
        s.cmdline-tools-latest
        s.platform-tools
        s.platforms-android-36
        s.build-tools-36-1-0
      ]);

      gradle = gradle_8_13;
    in
    stdenv.mkDerivation (finalAttrs: {
      pname = "ytdlnis";
      inherit version src;

      gradleBuildTask = ":app:assembleFdroidRelease";
      gradleUpdateTask = finalAttrs.gradleBuildTask;

      mitmCache = gradle.fetchDeps {
        inherit (finalAttrs) pname;
        pkg = finalAttrs.finalPackage;
        data = ./ytdlnis_deps.json;
        silent = false;
        useBwrap = false;
      };

      patches = [ ];

      nativeBuildInputs = [
        gradle
        jdk21_headless

        writableTmpDirAsHomeHook
      ];

      __darwinAllowLocalNetworking = true;
      __noChroot = stdenv.hostPlatform.isDarwin;

      env = {
        JAVA_HOME = jdk21_headless.passthru.home;
        ANDROID_HOME = "${androidSdk}/share/android-sdk";
        ANDROID_SDK_ROOT = "${androidSdk}/share/android-sdk";
        ANDROID_AAPT2_FROM_MAVEN_OVERRIDE = "${androidSdk}/share/android-sdk/build-tools/36.1.0/aapt2";
      };

      postPatch = ''
        substituteInPlace app/build.gradle \
          --replace-fail 'compileSdk = 36' 'compileSdk = 36; buildToolsVersion = "36.1.0"' \
          --replace-fail '            signingConfig signingConfigs.debug' '            signingConfig null'
      '';

      preConfigure = ''
                export HOME="$TMPDIR/home"
                export ANDROID_USER_HOME="$HOME/.android"
                mkdir -p "$ANDROID_USER_HOME"
                mkdir -p "$HOME/.gradle"
                echo "sdk.dir=${androidSdk}/share/android-sdk" > local.properties
                touch keystore.properties

                cat >> gradle.properties <<EOF
        systemProp.user.home=$HOME
        systemProp.android.user.home=$ANDROID_USER_HOME
        org.gradle.jvmargs=-Xmx4096m -Duser.home=$HOME -Dandroid.user.home=$ANDROID_USER_HOME
        EOF
      '';

      gradleFlags = [
        "--stacktrace"
        "-Dorg.gradle.jvmargs=-Xmx4096m"
        "-Dorg.gradle.java.installations.auto-download=false"
        "-Dorg.gradle.java.installations.paths=${jdk21_headless.passthru.home}"
        "-Dandroid.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.1.0/aapt2"
        "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.1.0/aapt2"
      ]
      ++ lib.optionals stdenv.hostPlatform.isDarwin [
        "--no-daemon"
        "--no-watch-fs"
        "-Dorg.gradle.vfs.watch=false"
      ];

      installPhase = ''
        runHook preInstall

        apk_dir="app/build/outputs/apk/fdroid/release"
        apk_path="$(find "$apk_dir" -maxdepth 1 -name '*-universal-*.apk' | head -n 1)"
        test -n "$apk_path"
        test -f "$apk_path"
        install -Dm644 "$apk_path" "$out/ytdlnis.apk"

        runHook postInstall
      '';

      passthru.updateScript = writeShellScriptBin "update-ytdlnis" ''
        set -euo pipefail
        package_file="app/apks/ytdlnis/package.nix"
        package_attr=".#apk_ytdlnis"
        fake_hash="${lib.fakeHash}"

        . "${../_shared/update-script-helpers.sh}"

        ${lib.getExe nix-update} --flake --src-only --version-regex='^v?([0-9]+\.[0-9]+\.[0-9]+(?:\.[0-9]+)?)$' apk_ytdlnis
        refresh_mitm_cache
      '';

      meta = with lib; {
        sourceProvenance = with sourceTypes; [ fromSource ];
        description = "YTDLnis downloader app for Android built from source";
        homepage = "https://github.com/deniscerri/ytdlnis";
        license = licenses.gpl3Only;
        platforms = platforms.unix;
      };
    });
in
mk-apk-package {
  inherit appPackage;
  mainApk = "ytdlnis.apk";
  signScriptName = "sign-ytdlnis";
  fdroid = {
    appId = "com.deniscerri.ytdl";
    metadataYml = ''
      Categories:
        - Multimedia
        - Internet
      License: GPL-3.0-only
      SourceCode: https://github.com/deniscerri/ytdlnis
      IssueTracker: https://github.com/deniscerri/ytdlnis/issues
      Changelog: https://github.com/deniscerri/ytdlnis/blob/main/CHANGELOG.md
      AutoName: YTDLnis
      Summary: yt-dlp based video and audio downloader
      Description: |-
        YTDLnis is a free and open source video and audio downloader for Android
        based on yt-dlp.
        This package builds YTDLnis from source.
    '';
  };
}
