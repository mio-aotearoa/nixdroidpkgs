{
  mk-apk-package,
  lib,
  jdk17_headless,
  gradle_9_6_1,
  stdenv,
  fetchFromGitHub,
  writeShellScriptBin,
  nix-update,

  writableTmpDirAsHomeHook,
  androidSdkBuilder,
  git,
  fetchpatch,
}:
let
  appPackage =
    let
      androidSdk = androidSdkBuilder (s: [
        s.cmdline-tools-latest
        s.platform-tools
        s.platforms-android-35
        s.platforms-android-36
        s.platforms-android-37-0
        s.build-tools-33-0-1
        s.build-tools-36-0-0
      ]);

      gradle = gradle_9_6_1;
    in
    stdenv.mkDerivation (finalAttrs: {
      pname = "zotero-android";
      version = "2.0.0-304";

      src = fetchFromGitHub {
        owner = "zotero";
        repo = "zotero-android";
        name = "zotero-android-source";
        # 1.0.19-32_3 is from an older upstream tag scheme with underscores.
        # Follow the X.Y.Z-N release tags (e.g. 1.0.0-303, 2.0.0-304):
        # https://github.com/zotero/zotero-android/tags
        tag = finalAttrs.version;
        hash = "sha256-8frei/39cu0qA3hW1In6Kd45s2KkLf9Jt/LpjHC2EB4=";
      };

      patches = [
        (fetchpatch {
          name = "Add a button to fetch all";
          url = "https://github.com/zotero/zotero-android/pull/291.patch";
          hash = "sha256-gdDpOwy5PUeDksqxz0B1DMHSSgH3nyj0vdQGSd0oNG4=";
        })
      ];

      gradleBuildTask = ":app:assembleInternalRelease";
      gradleUpdateTask = finalAttrs.gradleBuildTask;

      mitmCache = gradle.fetchDeps {
        inherit (finalAttrs) pname;
        attrPath = "apk_zotero-android";
        pkg = finalAttrs.finalPackage;
        data = ./zotero_android_deps.json;
        silent = false;
        useBwrap = false;
      };

      passthru.updateScript = writeShellScriptBin "update-zotero-android" ''
        set -euo pipefail
        latest="$(
          ${lib.getExe git} ls-remote --refs --tags https://github.com/zotero/zotero-android.git \
            | awk '$2 ~ /^refs\/tags\/[0-9]+\.[0-9]+\.[0-9]+-[0-9]+$/ {
                sub("^refs/tags/", "", $2)
                print $2
              }' \
            | sort -V \
            | tail -n 1
        )"
        if [[ -z "$latest" ]]; then
          echo "No matching Zotero Android release tag found" >&2
          exit 1
        fi

        ${lib.getExe nix-update} --flake --src-only --version="$latest" apk_zotero-android
        system="$(nix eval --impure --raw --expr builtins.currentSystem)"
        "$(nix build ".#legacyPackages.$system.apk_zotero-android.mitmCache.updateScript" --no-link --print-out-paths)"
      '';

      nativeBuildInputs = [
        gradle
        jdk17_headless

        writableTmpDirAsHomeHook
        git
      ];

      env = {
        JAVA_HOME = jdk17_headless.passthru.home;
        ANDROID_HOME = "${androidSdk}/share/android-sdk";
        ANDROID_SDK_ROOT = "${androidSdk}/share/android-sdk";
        ANDROID_AAPT2_FROM_MAVEN_OVERRIDE = "${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2";
        REALM_DISABLE_ANALYTICS = "true";
      };

      prePatch = ''
        substituteInPlace app/build.gradle.kts \
          --replace-fail 'import com.github.triplet.gradle.androidpublisher.ResolutionStrategy' "" \
          --replace-fail '    id("com.github.triplet.play") version "4.0.0"' "" \
          --replace-fail $'play {\n    track.set("internal")\n    defaultToAppBundles.set(true)\n    resolutionStrategy.set(ResolutionStrategy.AUTO)\n}\n' "" \
          --replace-fail '            signingConfig = signingConfigs.getAt("release")' ""
        echo cyB6IEYgdCBsIEYgUCAyIDEgYiA5IF8gXyBsIFEgMSBsIFEgTCB2IFQgWCBNIHcgeiBHIHogYSBxIHMgTiA0IDUgMCBJIGkgMyBTIHcgYyBCIEYgTSAxIFggZyBNIEQgeSB1IDQgaSBuIFEgaCA5IDAgQSBNIHAgVCBCIG8gMiA5IDQgVSB5IHkgLSB1IHogdCBTIEggZyBRIHQgOSA5IFkgSiBYIDYgVCAzIEkgRSBSIGwgRyBrIHkgeiBqIEkgdCBVIEMgUSAyIF8gNCBkIFEgMyB1IEggXyBsIFogYiBVIFogeCA1IDMgZCAyIGkgNiBvIGEgSSB1IGwgaCAzIDQgcyA3IFkgdiBRIHEgayB2IDQgRyBCIFQgdCBKIFYgWCB4IDAgSCBWIDEgZiByIDMgWSBmIHEgdCBOIG0geSBBIFAgXyBSIC0gcSBwIHcgOCB1IC0gNSBMIFggUyB5IDcgRyA5IFAgeSBUIEIgQyBVIGMgZyA0IFAgSCBoIFAgRiB2IEkgRyAtIEcgUCByIGIgYyA5IE8gdiBzIGIgVyBSIEggQiAtIC0gcCBDIGIgMiBTIDkgRiBYIFggNCBRIDUgeSBWIFIgUSBMIFogaSBqIEUgUSBsIFAgOCBsIHYgXyBuIFAgMyBJIHkgdyB4IC0gSCA1IDMgNSBEIHkgZiBGIEkgcyB1IHkgYyB1IHQgdyA4IHMgSCBmIHogMSBNIGsgMSBVIFIgciBlIG8gWSA5IDggUiBtIEMgZSA1IEogeiA4IFAgVCBhIHMgNCBCIC0gWiBvIGEgQiA5IEwgZyBTIGEgaCBEIDggeiBvIFMgeCB3IEkgNCByIEogSSBTIFAgViBQIDMgeSB3IEcgeSBQIFggeCBJIHkgVCBHIDEgQSBaIEIgbiBFIEMgVyBsIGQgRSBiIEUgaiA0IEEgeiBUIGwgQyB2IDAgNCBiIEQgNCB5IHMgNiB5IHogdCB1IHIgVSB0IFcgaiBxIEwgeCByIGkgNSBwIGcgZyBSIFcgdyA5IFcgRSBPIGkgSSBMIEggbSA0IFEgRCBaIFQgbiBNIHcgRiBEIHMgOCBxIEcgQSB1IFIgUSBhIGggUSBwIEkgaiAzIEUgbCB2IEsgbSBUIG4gMCBaIHogViBIIEsgViBsIGwgayA0IEogVCAtIEYgeSBzIE0gLSBGIDggVCBwIDIgWiBsIGwgTSBuIEYgeCB3IG0gaSBuIHQgbSBkIFcgRyBoIGwgRyBNIDMgVCBhIF8gcCBNIDYgQSBjIDcgYSBfIDUgSyBTIFggZSBLIHUgcCBqIEEgdSBQIEcgcCBfIEwgbSA1IEkgQyB1IGcgWiBRIFYgMSA5IFogNCBhIDUgYyBOIGogeCBuIDMgTyBSIEQgeSBoIGYgdyBiIE0gciBZIGYgWSBJIEogVCBiIEogTyB6IHMgbCBNIEEgZyBPIGIgdSBTIDUgeSAzIDUgbyB3IFAgaiBoIE4gSyAzIFcgSiBpIGcgMCB0IFkgNSBnIEYgaSBWIFAgNiBPIEUgWiBuIEkgZCAyIEcgcCB3IG0gVCBxIDQgSyBGIG0geiBNIF8gcCBYIFkgRSBPIHUgNiA5IFMgRCBhIE4gRCBwIEggXyBzIHcgTSB2IDUgTCBzIE0gSiBvIEkgSiBMIHQgeiBoIGEgSSBGIGggeSBnIEwgaiBVIDQgdCBJIGYgVyAK | base64 -d > pspdfkit-key.txt
      '';

      postPatch = ''
        find app/src/main/res -name "*.orig" -delete
        substituteInPlace app/src/main/java/org/zotero/android/screens/allitems/AllItemsPhoneAppSearchBar.kt \
          --replace-fail 'import androidx.compose.ui.Modifier' $'import androidx.compose.ui.Modifier\nimport androidx.compose.ui.res.stringResource'
      '';

      preConfigure = ''
        export ANDROID_USER_HOME="$HOME/.android"
        mkdir -p "$ANDROID_USER_HOME"
        echo "sdk.dir=${androidSdk}/share/android-sdk" > local.properties
      '';

      gradleFlags = [
        "-Dorg.gradle.java.installations.auto-download=false"
        "-Dorg.gradle.java.installations.paths=${jdk17_headless.passthru.home}"
        "-Dandroid.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2"
        "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2"
      ];

      installPhase = ''
        runHook preInstall
        install -Dm644 \
          app/build/outputs/apk/internal/release/app-internal-release-unsigned.apk \
          "$out/zotero-android.apk"
        runHook postInstall
      '';

      meta = with lib; {
        sourceProvenance = with sourceTypes; [ fromSource ];
        description = "Zotero Android beta build from source (unsigned)";
        homepage = "https://github.com/zotero/zotero-android";
        license = licenses.agpl3Only;
        platforms = platforms.unix;
      };
    });
in
mk-apk-package {
  inherit appPackage;
  mainApk = "zotero-android.apk";
  signScriptName = "sign-zotero-android";
  fdroid = {
    appId = "org.zotero.android";
    metadataYml = ''
      Categories:
        - Reading
        - Science & Education
      License: AGPL-3.0-only
      WebSite: https://www.zotero.org/
      SourceCode: https://github.com/zotero/zotero-android
      IssueTracker: https://github.com/zotero/zotero-android/issues
      Changelog: https://github.com/zotero/zotero-android/releases
      AutoName: Zotero
      Summary: Sync and manage your Zotero library on Android
      Description: |-
        Zotero is a research assistant for collecting, organizing,
        annotating, and syncing references, PDFs, and notes.

        This package is built from source from the latest upstream tag.
    '';
  };
}
