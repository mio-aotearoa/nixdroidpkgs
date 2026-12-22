{
  androidSdkBuilder,
  cmake,
  darwin,
  curl,
  fetchFromGitHub,
  fetchurl,
  git,
  path,
  rustPlatform,
  go,
  overrides-fromsrc,
  buildGradlePackage,
  gperf,
  jdk21_headless,
  lib,
  mkSignScript,
  meson,
  ninja,
  perl,
  pkg-config,
  python3,
  stdenv,
  unzip,
  which,
  cargo,
  rustc,
  writableTmpDirAsHomeHook,
  gradle_9_9_2,
  mergeLock,
  nix-update,
  writeShellScriptBin,
}:

let
  version = "13.3.15.0";

  src = fetchFromGitHub {
    owner = "forkgram";
    repo = "forkgram-classic";
    name = "forkgram-classic-source";
    tag = version;
    hash = "sha256-ESB4t4qFAIFQIfX6sQoSY7FRRQxxDti0TsUNn5ZRA0E=";
    fetchSubmodules = true;
  };

  # build_opus.sh downloads opus's DRED/dnn model archive (sha256 pinned in
  # third_party/xiph/opus/autogen.sh) from media.xiph.org.
  opusModelTarball = fetchurl {
    url = "https://media.xiph.org/opus/models/opus_data-a5177ec6fb7d15058e99e57029746100121f68e4890b1467d4094aa336b6013e.tar.gz";
    hash = "sha256-pRd+xvt9FQWOmeVwKXRhABIfaOSJCxRn1AlKoza2AT4=";
  };

  natives =
    import ../_shared/telegram-fork-natives.nix
      {
        inherit
          androidSdkBuilder
          path
          rustPlatform
          stdenv
          ;
      }
      {
        inherit version src opusModelTarball;
        cargoHashes = {
          nova = "sha256-QnuoO5sI268BTvsJO6P/obzTuLRPEVzuf6sV/Io2uns=";
          tgrust = "sha256-X/3/iYfsQniaoaVEATbwSXtbYXGX6nCLipD13cEHPYg=";
        };
        withNdk28 = true;
        withTwidgetRust = true;
      };

  inherit (natives)
    androidSdk
    novaCargoDeps
    tgrustCargoDeps
    ;

in
buildGradlePackage {
  pname = "forkgram-classic";
  inherit version src;

  __darwinAllowLocalNetworking = true;
  __noChroot = stdenv.hostPlatform.isDarwin;

  gradle = gradle_9_9_2;

  lockFile = mergeLock [
    ./gradle.lock
    ./gradle.generated.lock
  ];

  overrides = overrides-fromsrc;

  buildJdk = jdk21_headless;

  nativeBuildInputs = [
    androidSdk
    cmake
    curl
    git
    gperf
    go
    cargo
    rustc
    jdk21_headless
    meson
    ninja
    perl
    python3
    unzip
    which
    pkg-config
    writableTmpDirAsHomeHook
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    darwin.system_cmds
  ];

  patches = [
    ../forkgram/use-prebuilt-rust-bundle.patch
    ./0001-Killergram.patch
    ./fdroid.patch
    ./android-cmake.patch
  ];

  postPatch = ''

            find . -name "build.gradle" -type f -print0 | while IFS= read -r -d "" file; do if grep -q "androidx.annotation:annotation:" "$file"; then substituteInPlace "$file" --replace-fail "androidx.annotation:annotation:" "androidx.annotation:annotation-jvm:"; fi; done
            

            ${natives.installOpusModel}
            ${natives.installRustBundle}
            patchShebangs TMessagesProj/jni/

            substituteInPlace TMessagesProj/jni/prepare.py \
              --replace-fail "return 'rm -rf ' + folder" "return 'true'" \
              --replace-quiet "git submodule init && git submodule update" "" \
              --replace-quiet "git submodule update --init --recursive" "" \
              --replace-quiet "git checkout -- prebuild" "" \
              --replace-quiet "./prebuild/build_all.sh" "bash -x ./prebuild/build_all.sh" \
              --replace-quiet "cd boringssl && git reset --hard HEAD && cd .." "" \
              --replace-quiet "git reset HEAD tde2e/ && git checkout -- tde2e/" "" \
              --replace-quiet "cd tde2e_source && git reset --hard HEAD && cd .." "" \
              --replace-quiet "git checkout -- ffmpeg" "" \
              --replace-quiet "git checkout -- prebuild" ""

            # prepare.py stages still shell out to git; an empty repo is enough.
            git -C . init
            git -C . config user.email 'nixbld@localhost'
            git -C . config user.name 'nixbld'
            git -C . commit --allow-empty -m 'nix source' --quiet

            substituteInPlace TMessagesProj/jni/CMakeLists.txt \
              --replace-fail 'set(CMAKE_C_FLAGS "''${CMAKE_C_FLAGS} -ffunction-sections -fdata-sections -fvisibility=hidden -flto=full")' 'set(CMAKE_C_FLAGS "''${CMAKE_C_FLAGS} -ffunction-sections -fdata-sections -fvisibility=hidden")' \
              --replace-fail 'set(CMAKE_CXX_FLAGS "''${CMAKE_CXX_FLAGS} -ffunction-sections -fdata-sections -fvisibility=hidden -fvisibility-inlines-hidden -flto=full")' 'set(CMAKE_CXX_FLAGS "''${CMAKE_CXX_FLAGS} -ffunction-sections -fdata-sections -fvisibility=hidden -fvisibility-inlines-hidden")' \
              --replace-fail 'set(CMAKE_SHARED_LINKER_FLAGS "''${CMAKE_SHARED_LINKER_FLAGS} -flto=full -Wl,--gc-sections -Wl,--icf=safe -Wl,-Bsymbolic")' 'set(CMAKE_SHARED_LINKER_FLAGS "''${CMAKE_SHARED_LINKER_FLAGS} -Wl,--gc-sections -Wl,-Bsymbolic")'

            echo "APP_ID=14577864" >> gradle.properties
            echo "APP_HASH=54d3ae230fd8f985ce9adccf08fbd9d6" >> gradle.properties
            substituteInPlace gradle.properties \
              --replace-fail "F_DROID=0" "F_DROID=1"

            echo "cmake.dir=${cmake}" >> local.properties
            echo "ndk.dir=${androidSdk}/share/android-sdk/ndk/27.2.12479018" >> local.properties
            echo "android.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2" >> gradle.properties
            # The media3 modules are an included build: it reads its own gradle.properties,
            # so the aapt2 override has to go there too.
            echo "android.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/36.0.0/aapt2" \
              >> TMessagesProj_Modules/media/gradle.properties



            # F-Droid signing config references release.keystore; regenerate for build, re-sign externally.
            rm -f TMessagesProj/config/release.keystore
            keytool -genkey -v \
              -keystore TMessagesProj/config/release.keystore \
              -alias androidkey -keyalg RSA -keysize 2048 -validity 10000 \
              -storepass android -keypass android \
              -dname "CN=Forkgram Classic Build"

            for f in TMessagesProj/jni/build_boringssl.sh \
                     TMessagesProj/jni/tde2e/build-tdlib.sh; do
              if [ ! -f "$f" ]; then continue; fi
              if grep -q "ANDROID_API=16" "$f" 2>/dev/null; then
                substituteInPlace "$f" --replace-fail "ANDROID_API=16" "ANDROID_API=21"
              fi
              if grep -q "android-16" "$f" 2>/dev/null; then
                substituteInPlace "$f" --replace-fail "android-16" "android-21"
              fi
              substituteInPlace "$f" \
                --replace-quiet "\''${TOOLS_PREFIX}ar" "\''${LLVM_BIN}/llvm-ar" \
                --replace-quiet "\''${TOOLS_PREFIX}ld" "\''${LLVM_BIN}/ld.lld" \
                --replace-quiet "\''${TOOLS_PREFIX}strip" "\''${LLVM_BIN}/llvm-strip" \
                --replace-quiet "\''${TOOLS_PREFIX}nm" "\''${LLVM_BIN}/llvm-nm"
            done


            # boringssl runs 'go run err_data_generate.go' with vendored golang.org/x/{crypto,net}.
            mkdir -p TMessagesProj/jni/boringssl/vendor/golang.org/x/crypto
            mkdir -p TMessagesProj/jni/boringssl/vendor/golang.org/x/net
            cat > TMessagesProj/jni/boringssl/vendor/modules.txt << 'EOF'
            # golang.org/x/crypto v0.0.0-20210513164829-c07d793c2f9a
            ## explicit; go 1.11
            # golang.org/x/net v0.0.0-20210614182718-04defd469f4e
            ## explicit; go 1.17
    EOF
  '';

  dontUseCmakeConfigure = true;
  dontUseNinjaBuild = true;
  dontUseMesonConfigure = true;

  env = {
    ANDROID_HOME = "${androidSdk}/share/android-sdk";
    ANDROID_SDK_ROOT = "${androidSdk}/share/android-sdk";
    ANDROID_NDK_HOME = "${androidSdk}/share/android-sdk/ndk/27.2.12479018";
    ANDROID_NDK_ROOT = "${androidSdk}/share/android-sdk/ndk/27.2.12479018";
    JAVA_HOME = jdk21_headless.passthru.home;
    GOFLAGS = "-mod=vendor";
  };

  gradleFlags = [
    "--no-daemon"
    "--no-watch-fs"
    "-Dorg.gradle.vfs.watch=false"
    "-Dorg.gradle.java.home=${jdk21_headless.passthru.home}"
    "-Dorg.gradle.java.installations.auto-download=false"
    "-Dorg.gradle.java.installations.paths=${jdk21_headless.passthru.home}"
  ];

  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
    export HOME="$TMPDIR/home"
    mkdir -p "$HOME"
    export ANDROID_USER_HOME="$HOME/.android"
    export GRADLE_USER_HOME="$HOME/.gradle"
    mkdir -p "$ANDROID_USER_HOME" "$GRADLE_USER_HOME"
    export GRADLE_OPTS="''${GRADLE_OPTS:+$GRADLE_OPTS }-Duser.home=$HOME"
  '';

  gradleBuildFlagsArray = [ ":TMessagesProj_App:assembleAfatFd_v8aRelease" ];

  installPhase = ''
    runHook preInstall
    install -Dm644 TMessagesProj_App/build/outputs/apk/afatFd_v8a/release/*.apk "$out/forkgram-classic.apk"
    runHook postInstall
  '';

  passthru = {
    inherit novaCargoDeps tgrustCargoDeps;
    signScript = mkSignScript {
      name = "sign-forkgram-classic";
      apkPath = "${placeholder "out"}/forkgram-classic.apk";
      defaultOut = "forkgram-classic-signed.apk";
    };
    updateScript = writeShellScriptBin "update-forkgram-classic" ''
      set -euo pipefail

      package_file="app/apks/forkgram-classic/package.nix"
      package_attr=".#apk_forkgram-classic"
      fake_hash="${lib.fakeHash}"
      . "${../_shared/update-script-helpers.sh}"
      ${lib.getExe nix-update} --flake --src-only "$@" apk_forkgram-classic
      refresh_update_deps novaCargoDeps.vendorStaging tgrustCargoDeps.vendorStaging
      refresh_gradle_lock ${gradle_9_9_2.version} app/apks/forkgram-classic/gradle.generated.lock
    '';
  };

  meta = with lib; {
    description = "Telegram Android client fork (Forkgram Classic)";
    homepage = "https://github.com/forkgram/forkgram-classic";
    license = licenses.gpl2Plus;
    platforms = platforms.unix;
    mainApk = "forkgram-classic.apk";
    appId = "org.forkgram.classic";
    metadataYml = ''
      Categories:
        - Internet
      License: GPL-2.0-or-later
      SourceCode: https://github.com/forkgram/forkgram-classic
      IssueTracker: https://github.com/forkgram/forkgram-classic/issues
      AutoName: Forkgram Classic
      Summary: Telegram client fork (classic UI)
      Description: |-
        Forkgram Classic is a Telegram Android client fork with the classic UI.
    '';
  };
}
