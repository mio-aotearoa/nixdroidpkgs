{
  mk-apk-package,
  lib,
  path,
  gradle_9_8_2,
  jdk25_headless,
  stdenv,
  fetchFromGitHub,
  writableTmpDirAsHomeHook,
  androidSdkBuilder,
  git,
  rustPlatform,
  cargo,
  rustc,
  writeShellScriptBin,
  nix-update,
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
        s.build-tools-36-0-0
        s.build-tools-37-0-0
      ]);

      gradle = gradle_9_8_2;

      # Follow the SDK revision in the app’s gradle/libs.versions.toml.
      sdkSrc = fetchFromGitHub {
        owner = "bitwarden";
        repo = "sdk-internal";
        rev = "569e7756";
        hash = "sha256-DaTmct99oD3KA7LCutGhQHkUwmRbHWeXaCM8GiJZano=";
      };

      sdkCargoDeps = rustPlatform.fetchCargoVendor {
        pname = "bitwarden-sdk-generated-java-vendor";
        version = "3.0.0";
        src = sdkSrc;
        cargoRoot = ".";
        hash = "sha256-sKeKWIW45YQXEIchVBjpmZOslaqK9K6tdhUxaVDKC+E=";
      };

      androidCrossConfig = {
        config.allowUnfree = true;
        localSystem = stdenv.buildPlatform.system;
      };

      aarch64AndroidPkgs = import path (
        androidCrossConfig
        // {
          crossSystem = {
            config = "aarch64-unknown-linux-android";
            androidSdkVersion = "35";
            androidNdkVersion = "29";
            useAndroidPrebuilt = true;
            rust.rustcTarget = "aarch64-linux-android";
          };
        }
      );

      x86_64AndroidPkgs = import path (
        androidCrossConfig
        // {
          crossSystem = {
            config = "x86_64-unknown-linux-android";
            androidSdkVersion = "35";
            androidNdkVersion = "29";
            useAndroidPrebuilt = true;
            rust.rustcTarget = "x86_64-linux-android";
          };
        }
      );

      mkBitwardenUniffi =
        {
          crossPkgs,
          rustTarget,
        }:
        crossPkgs.rustPlatform.buildRustPackage {
          pname = "bitwarden-uniffi";
          version = "3.0.0";

          src = sdkSrc;

          cargoDeps = sdkCargoDeps;

          doCheck = false;
          # nixpkgs defaults to forcing system libs (AWS_LC_SYS_USE_SYSTEM etc.),
          # which cannot be satisfied when cross-compiling for Android.
          dontCargoUseSystemLibs = true;
          cargoBuildFlags = [ "-p bitwarden-uniffi" ];
          CARGO_BUILD_TARGET = rustTarget;
          preBuild = ''
            export RUST_LOG=info
          '';

          installPhase = ''
            runHook preInstall
            install -Dm755 \
              target/${rustTarget}/release/libbitwarden_uniffi.so \
              "$out/lib/libbitwarden_uniffi.so"
            runHook postInstall
          '';
        };

      uniffiArm64 = mkBitwardenUniffi {
        crossPkgs = aarch64AndroidPkgs;
        rustTarget = "aarch64-linux-android";
      };

      uniffiX8664 = mkBitwardenUniffi {
        crossPkgs = x86_64AndroidPkgs;
        rustTarget = "x86_64-linux-android";
      };

      uniffiBindgen = rustPlatform.buildRustPackage {
        pname = "bitwarden-uniffi-bindgen";
        version = "3.0.0";
        src = sdkSrc;
        cargoDeps = sdkCargoDeps;
        cargoBuildFlags = [ "-p uniffi-bindgen" ];
        doCheck = false;
        preBuild = ''
          export RUST_LOG=info
        '';
      };

      sdkGeneratedJava = stdenv.mkDerivation {
        pname = "bitwarden-sdk-generated-java";
        version = "3.0.0";
        src = sdkSrc;
        cargoRoot = ".";
        cargoDeps = sdkCargoDeps;
        nativeBuildInputs = [
          rustPlatform.cargoSetupHook
          cargo
          rustc
          uniffiBindgen
        ];
        dontConfigure = true;
        dontFixup = true;
        buildPhase = ''
          runHook preBuild
          mkdir -p sdk/src/main/jniLibs/arm64-v8a
          cp ${uniffiArm64}/lib/libbitwarden_uniffi.so sdk/src/main/jniLibs/arm64-v8a/
          ${uniffiBindgen}/bin/uniffi-bindgen generate \
            ./sdk/src/main/jniLibs/arm64-v8a/libbitwarden_uniffi.so \
            --library \
            --language kotlin \
            --no-format \
            --out-dir sdk/src/main/java
          runHook postBuild
        '';
        installPhase = ''
          runHook preInstall
          mkdir -p "$out"
          mv sdk/src/main/java "$out/java"
          runHook postInstall
        '';
      };

    in
    stdenv.mkDerivation (finalAttrs: {
      pname = "bitwarden-authenticator";
      version = "2026.12.0";

      src = fetchFromGitHub {
        owner = "bitwarden";
        repo = "android";
        tag = "v${finalAttrs.version}-bwa";
        hash = "sha256-dKstKYxhBuE9UEdDJgKHdfdqv2nVyRlL403rZXRjzWU=";
      };

      gradleBuildTask = ":authenticator:assembleRelease";
      gradleUpdateTask = finalAttrs.gradleBuildTask;

      mitmCache = gradle.fetchDeps {
        inherit (finalAttrs) pname;
        pkg = finalAttrs.finalPackage;
        data = ./bitwarden-authenticator_deps.json;
        silent = false;
        useBwrap = false;
      };

      nativeBuildInputs = [
        gradle
        jdk25_headless
        writableTmpDirAsHomeHook
        git
      ];

      env = {
        JAVA_HOME = jdk25_headless;
        ANDROID_HOME = "${androidSdk}/share/android-sdk";
        ANDROID_SDK_ROOT = "${androidSdk}/share/android-sdk";
        ANDROID_AAPT2_FROM_MAVEN_OVERRIDE = "${androidSdk}/share/android-sdk/build-tools/37.0.0/aapt2";
      };

      preConfigure = ''
        for proxy_var in http_proxy https_proxy HTTP_PROXY HTTPS_PROXY; do
          proxy_val="$(printenv "$proxy_var" || true)"
          if [ -n "$proxy_val" ] && [ "''${proxy_val#*://}" = "$proxy_val" ]; then
            export "$proxy_var=http://$proxy_val"
          fi
        done
        export ANDROID_USER_HOME="$HOME/.android"
        mkdir -p "$ANDROID_USER_HOME"
        echo "sdk.dir=${androidSdk}/share/android-sdk" > local.properties

        # Use locally built sdk-internal artifact instead of private GitHub Packages.
        find . -name "*.lockfile" -delete || true
        substituteInPlace build.gradle.kts --replace-warn "lockMode.set(LockMode.STRICT)" ""
        cat > user.properties <<EOF
        localSdk=true
        gitHubToken=
        EOF
        substituteInPlace gradle/libs.versions.toml \
          --replace-fail 'bitwarden-sdk = { module = "com.bitwarden:sdk-android", version.ref = "bitwardenSdk" }' 'bitwarden-sdk = { module = "com.bitwarden:sdk-android", version = "LOCAL" }'
      '';

      preBuild = ''
        repoRoot="$PWD"
        sdkKotlinDir="$PWD/.nix-sdk-internal/crates/bitwarden-uniffi/kotlin"
        mkdir -p "$PWD/.nix-sdk-internal"
        cp -R ${sdkSrc}/. "$PWD/.nix-sdk-internal/"
        chmod -R u+w "$PWD/.nix-sdk-internal"

        cd "$sdkKotlinDir"
        substituteInPlace "$repoRoot/authenticator/build.gradle.kts" \
          --replace-fail "    alias(libs.plugins.crashlytics)" "" \
          --replace-fail "    alias(libs.plugins.google.services)" "" \
          --replace-fail "    implementation(platform(libs.google.firebase.bom))" "" \
          --replace-fail "    implementation(libs.google.firebase.cloud.messaging)" "" \
          --replace-fail "    implementation(libs.google.firebase.crashlytics)" ""
        substituteInPlace "$repoRoot/authenticator/src/main/kotlin/com/bitwarden/authenticator/data/platform/manager/CrashLogsManagerImpl.kt" \
          --replace-fail "import com.google.firebase.Firebase" "" \
          --replace-fail "import com.google.firebase.crashlytics.crashlytics" "" \
          --replace-fail "            Firebase.crashlytics.setCrashlyticsCollectionEnabled(value)" ""
        # Use the verifier classes from the vendored Cargo dependency.
        substituteInPlace sdk/build.gradle \
          --replace-fail "def branchName = execOutput('git', 'branch', '--show-current')" "def branchName = 'main'" \
          --replace-fail "def aboutThisPackage = composeDescription()" "def aboutThisPackage = 'Bitwarden SDK ${sdkSrc.rev}'" \
          --replace-fail "implementation files(findRustlsPlatformVerifierClassesJar())" \
            "implementation files(project.zipTree(project.fileTree('${sdkCargoDeps}').matching { include '**/rustls-platform-verifier-*.aar' }.singleFile).matching { include 'classes.jar' }.singleFile)"
        substituteInPlace settings.gradle \
          --replace-fail "include ':app'" ""
        mkdir -p ./sdk/src/main/jniLibs/{arm64-v8a,x86_64}
        cp ${uniffiArm64}/lib/libbitwarden_uniffi.so ./sdk/src/main/jniLibs/arm64-v8a/
        cp ${uniffiX8664}/lib/libbitwarden_uniffi.so ./sdk/src/main/jniLibs/x86_64/

        mkdir -p ./sdk/src/main/java
        cp -R ${sdkGeneratedJava}/java/. ./sdk/src/main/java/
        chmod -R u+w ./sdk/src/main/java
        command gradle "''${gradleFlagsArray[@]}" \
          "-Pandroid.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/37.0.0/aapt2" \
          sdk:publishToMavenLocal -Pversion=LOCAL

        cd "$repoRoot"
      '';

      gradleFlags = [
        "-xlintVitalRelease"
        "-Dorg.gradle.java.installations.auto-download=false"
        "-Dorg.gradle.java.installations.paths=${jdk25_headless}"
        "-Dandroid.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/37.0.0/aapt2"
        "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/37.0.0/aapt2"
      ];

      installPhase = ''
        runHook preInstall
        install -Dm644 \
          authenticator/build/outputs/apk/release/com.bitwarden.authenticator.apk \
          "$out/bitwarden-authenticator.apk"
        runHook postInstall
      '';

      passthru = {
        # Refreshed by passthru.updateScript when the sdk-internal pin moves.
        inherit sdkSrc;
        sdkCargoVendor = sdkCargoDeps.vendorStaging;
      };

      passthru.updateScript = writeShellScriptBin "update-bitwarden-authenticator" ''
        set -euo pipefail

        package_file="app/apks/bitwarden-authenticator/package.nix"
        package_attr=".#apk_bitwarden-authenticator"
        fake_hash="${lib.fakeHash}"

        . "${../_shared/update-script-helpers.sh}"

        ${lib.getExe nix-update} --flake --version-regex='^v?([0-9]+\.[0-9]+\.[0-9]+)-bwa$' --src-only apk_bitwarden-authenticator

        # The app pins a bitwarden/sdk-internal revision through
        # gradle/libs.versions.toml (bitwardenSdk = "4.0.0-<build>-<rev>").
        # A version bump usually moves it; a stale pin fails to compile
        # because the app uses SDK APIs missing from the old revision.
        src="$(nix build "$package_attr.src" --no-link --print-out-paths)"
        sdk_spec="$(sed -n 's/^bitwardenSdk *= *"\([^"]*\)".*/\1/p' "$src/gradle/libs.versions.toml" | head -n 1)"
        if [[ -z "$sdk_spec" ]]; then
          echo "error: could not read bitwardenSdk from $src/gradle/libs.versions.toml" >&2
          exit 1
        fi
        sdk_rev="''${sdk_spec##*-}"
        old_rev="$(nix eval --impure --raw "$package_attr.sdkSrc.rev")"
        if [[ "$sdk_rev" != "$old_rev" ]]; then
          echo "sdk-internal: $old_rev -> $sdk_rev"
          replace_literal "rev = \"$old_rev\";" "rev = \"$sdk_rev\";"
          refresh_update_deps sdkSrc
        fi

        refresh_update_deps sdkCargoVendor
        refresh_mitm_cache
      '';

      meta = with lib; {
        sourceProvenance = with sourceTypes; [ fromSource ];
        description = "Bitwarden Authenticator for Android (unsigned)";
        homepage = "https://github.com/bitwarden/android";
        license = licenses.gpl3Only;
        platforms = platforms.unix;
      };
    });
in
mk-apk-package {
  inherit appPackage;
  mainApk = "bitwarden-authenticator.apk";
  signScriptName = "sign-bitwarden-authenticator";
  fdroid = {
    appId = "com.bitwarden.authenticator";
    metadataYml = ''
      Categories:
        - Security
      License: GPL-3.0-only
      SourceCode: https://github.com/bitwarden/android
      IssueTracker: https://github.com/bitwarden/android/issues
      Changelog: https://github.com/bitwarden/android/releases
      AutoName: Bitwarden Authenticator
      Summary: Open-source TOTP authenticator
      Description: |-
        Bitwarden Authenticator stores and generates two-factor
        authentication (TOTP) verification codes.

        This package builds Bitwarden Authenticator from source.
    '';
  };
}
