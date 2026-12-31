# Native JNI libraries shared by the Telegram Android forks in
# app/apks/forkgram and app/apks/forkgram-classic: the Rust static libraries
# are built with the same cross Rust toolchain from each package's own source
# checkout. Both packages link the bundled libtgrust.a archive and the Nova
# JavaScript engine.
#
# Usage:
#   natives = import ../_shared/telegram-fork-natives.nix {
#     inherit androidSdkBuilder path rustPlatform stdenv;
#   } { inherit version src cargoHashes; };
{
  androidSdkBuilder,
  path,
  rustPlatform,
  stdenv,
}:
{
  version,
  src,
  cargoHashes,
  # Forkgram 13.4.4.0's media3 widgets build lib-effect-ndk with NDK 28.2.
  withNdk28 ? false,
  withTwidgetRust ? false,
  # build_opus.sh downloads opus's DRED/dnn model archive; prefetch it here so
  # the build stays offline.
  opusModelTarball ? null,
}:
let
  androidSdk = androidSdkBuilder (
    s:
    [
      s.cmdline-tools-latest
      s.platform-tools
      s.platforms-android-36
      s.platforms-android-35
      s.build-tools-36-0-0
    ]
    ++ [ s.ndk-27-2-12479018 ]
    ++ (if withNdk28 then [ s.ndk-28-2-13676358 ] else [ ])
  );

  androidCrossConfig = {
    config.allowUnfree = true;
    localSystem = stdenv.buildPlatform.system;
  };

  mkAndroidPkgs =
    {
      config,
      rustTarget,
    }:
    import path (
      androidCrossConfig
      // {
        crossSystem = {
          inherit config;
          androidSdkVersion = "35";
          androidNdkVersion = "29";
          useAndroidPrebuilt = true;
          rust.rustcTarget = rustTarget;
        };
      }
    );

  aarch64AndroidPkgs = mkAndroidPkgs {
    config = "aarch64-unknown-linux-android";
    rustTarget = "aarch64-linux-android";
  };

  armv7AndroidPkgs = mkAndroidPkgs {
    config = "armv7a-unknown-linux-androideabi";
    rustTarget = "armv7-linux-androideabi";
  };

  tlottieCargoDeps = rustPlatform.fetchCargoVendor {
    pname = "forkgram-tlottie";
    inherit version src;
    cargoRoot = "TMessagesProj/jni/tlottie";
    hash = "sha256-R/l5zMRB/2/a4Yf6toPBBvJ1SvebWsGeumwW9U6b7So=";
  };

  mkTlottieArchive =
    {
      abi,
      crossPkgs,
      rustTarget,
    }:
    crossPkgs.rustPlatform.buildRustPackage {
      pname = "forkgram-tlottie-${abi}";
      inherit version src;

      sourceRoot = "${src.name}/TMessagesProj/jni/tlottie";
      cargoDeps = tlottieCargoDeps;
      CARGO_BUILD_TARGET = rustTarget;
      doCheck = false;

      buildPhase = ''
        runHook preBuild
        cargo rustc \
          --profile release-nostd \
          --target ${rustTarget} \
          --lib \
          --no-default-features \
          --features cpu,no-std,c-api \
          --crate-type staticlib
        runHook postBuild
      '';

      installPhase = ''
        runHook preInstall
        install -Dm644 target/${rustTarget}/release-nostd/libtlottie.a \
          "$out/${abi}/libtlottie.a"
        runHook postInstall
      '';
    };

  tlottieArm64 = mkTlottieArchive {
    abi = "arm64-v8a";
    crossPkgs = aarch64AndroidPkgs;
    rustTarget = "aarch64-linux-android";
  };

  tlottieArmv7 = mkTlottieArchive {
    abi = "armeabi-v7a";
    crossPkgs = armv7AndroidPkgs;
    rustTarget = "armv7-linux-androideabi";
  };

  walletCargoDeps = rustPlatform.fetchCargoVendor {
    pname = "forkgram-wallet";
    inherit version src;
    cargoRoot = "TMessagesProj/jni/gram-wallet";
    hash = "sha256-awT4+c2Woe2SrnXPKS9uhvDuyYlhxp6CZMdHpXBIAog=";
  };

  llvmObjcopy = "${androidSdk}/share/android-sdk/ndk/27.2.12479018/toolchains/llvm/prebuilt/linux-x86_64/bin/llvm-objcopy";

  mkWalletArchive =
    {
      abi,
      crossPkgs,
      rustTarget,
    }:
    crossPkgs.rustPlatform.buildRustPackage {
      pname = "forkgram-wallet-${abi}";
      inherit version src;

      sourceRoot = "${src.name}/TMessagesProj/jni/gram-wallet";
      cargoDeps = walletCargoDeps;
      CARGO_BUILD_TARGET = rustTarget;
      doCheck = false;

      buildPhase = ''
        runHook preBuild
        cargo rustc \
          --release \
          --target ${rustTarget} \
          --lib \
          --crate-type staticlib
        runHook postBuild
      '';

      installPhase = ''
        runHook preInstall
        install -Dm644 target/${rustTarget}/release/libgram_wallet.a \
          "$out/${abi}/libwallet_engine.a"
        "${llvmObjcopy}" \
          --redefine-sym rust_eh_personality=wallet_engine_rust_eh_personality \
          --redefine-sym DW.ref.rust_eh_personality=DW.ref.wallet_engine_rust_eh_personality \
          "$out/${abi}/libwallet_engine.a"
        runHook postInstall
      '';
    };

  walletArm64 = mkWalletArchive {
    abi = "arm64-v8a";
    crossPkgs = aarch64AndroidPkgs;
    rustTarget = "aarch64-linux-android";
  };

  walletArmv7 = mkWalletArchive {
    abi = "armeabi-v7a";
    crossPkgs = armv7AndroidPkgs;
    rustTarget = "armv7-linux-androideabi";
  };

  # Forkgram 13.4.4.0 builds every Rust library (tlottie, tinyasr, tinylid,
  # Wallet Engine through gram-wallet, the MTProto engine) into a single static
  # archive per ABI, libtgrust.a, from the jni/rust-bundle workspace. The
  # source checkout already ships Wallet Engine's generated C++ bindings under
  # prebuild/include/wallet-engine, so only the archive has to be built here.
  # Adapted from TMessagesProj/jni/prebuild/build_rust_bundle.sh (GPL-2.0,
  # https://github.com/forkgram/TelegramAndroid/blob/13.4.4.0/TMessagesProj/jni/prebuild/build_rust_bundle.sh).
  llvmBin = "${androidSdk}/share/android-sdk/ndk/27.2.12479018/toolchains/llvm/prebuilt/linux-x86_64/bin";

  tgrustCargoDeps = rustPlatform.fetchCargoVendor {
    pname = "forkgram-rust-bundle";
    inherit version src;
    cargoRoot = "TMessagesProj/jni/rust-bundle";
    hash = cargoHashes.tgrust;
  };

  mkTgrustArchive =
    {
      abi,
      crossPkgs,
      rustTarget,
      clangTriple,
      targetEnv,
      targetKey,
    }:
    let
      clang = "${llvmBin}/${clangTriple}21-clang";
    in
    crossPkgs.rustPlatform.buildRustPackage {
      pname = "forkgram-tgrust-${abi}";
      inherit version src;

      sourceRoot = "${src.name}/TMessagesProj/jni/rust-bundle";
      cargoDeps = tgrustCargoDeps;
      CARGO_BUILD_TARGET = rustTarget;
      doCheck = false;

      env = {
        "CC_${targetEnv}" = clang;
        "CXX_${targetEnv}" = "${clang}++";
        "AR_${targetEnv}" = "${llvmBin}/llvm-ar";
        "CARGO_TARGET_${targetKey}_LINKER" = clang;
      };

      buildPhase = ''
        runHook preBuild

        # Match build_rust_bundle.sh: arm64 uses the aes crate's ARMv8 Crypto
        # Extensions, armv7 gets NEON.
        flags=(-Cdebuginfo=0)
        if [ "${abi}" = arm64-v8a ]; then flags+=(--cfg aes_armv8); fi
        if [ "${abi}" = armeabi-v7a ]; then flags+=(-Ctarget-feature=+neon); fi
        CARGO_ENCODED_RUSTFLAGS=$(IFS=$'\037'; echo "''${flags[*]}")
        export CARGO_ENCODED_RUSTFLAGS
        unset RUSTFLAGS

        # Match build_rust_bundle.sh: the MTProto engine patch adds the
        # preferred WebSocket relay routes API used by the C++ client.
        chmod -R u+w "../mtproto-engine"
        patch -p1 -d "../mtproto-engine" \
          < "../prebuild/patches/mtproto-engine/0001-prefer-websocket-relay-routes.patch"

        cargo build --lib --locked --offline --profile release --target ${rustTarget}

        artifact="target/${rustTarget}/release/libtgrust.a"
        prelinked="target/${rustTarget}/release/tgrust.o"

        # One pre-linked object with only the libraries' C APIs global, so the
        # Rust standard library symbols stay local to the archive.
        "${llvmBin}/ld.lld" -r --whole-archive "$artifact" -o "$prelinked"
        "${llvmBin}/llvm-objcopy" --wildcard \
          --keep-global-symbol='tlottie_*' \
          --keep-global-symbol='tinyasr_*' \
          --keep-global-symbol='tinylid_*' \
          --keep-global-symbol='mt_*' \
          --keep-global-symbol='twc_*' \
          --keep-global-symbol='prisma_*' \
          --keep-global-symbol='uniffi_*' \
          --keep-global-symbol='UNIFFI_*' \
          --keep-global-symbol='ffi_wallet_*' \
          --keep-global-symbol='ffi_gram_*' \
          "$prelinked"

        runHook postBuild
      '';

      installPhase = ''
        runHook preInstall
        mkdir -p "$out/${abi}"
        "${llvmBin}/llvm-ar" rcD "$out/${abi}/libtgrust.a" \
          target/${rustTarget}/release/tgrust.o
        runHook postInstall
      '';
    };

  tgrustArm64 = mkTgrustArchive {
    abi = "arm64-v8a";
    crossPkgs = aarch64AndroidPkgs;
    rustTarget = "aarch64-linux-android";
    clangTriple = "aarch64-linux-android";
    targetEnv = "aarch64_linux_android";
    targetKey = "AARCH64_LINUX_ANDROID";
  };

  tgrustArmv7 = mkTgrustArchive {
    abi = "armeabi-v7a";
    crossPkgs = armv7AndroidPkgs;
    rustTarget = "armv7-linux-androideabi";
    clangTriple = "armv7a-linux-androideabi";
    targetEnv = "armv7_linux_androideabi";
    targetKey = "ARMV7_LINUX_ANDROIDEABI";
  };

  # Forkgram 13.4.4.0 also builds Nova, the Rust JavaScript engine of the HTML
  # widgets (jni/twidget), from the nova-safe checkout in the source tree.
  # Adapted from TMessagesProj/jni/prebuild/build_nova.sh (GPL-2.0,
  # https://github.com/forkgram/TelegramAndroid/blob/13.4.4.0/TMessagesProj/jni/prebuild/build_nova.sh).
  # Since 13.4.7.0 the widget archive incorporates Nova.
  # Forkgram build_twidget_rust.sh (GPL-2.0):
  # https://github.com/forkgram/TelegramAndroid/blob/13.4.7.0/TMessagesProj/jni/prebuild/build_twidget_rust.sh
  widgetCargoRoot =
    if withTwidgetRust then "TMessagesProj/jni/twidget/rust" else "TMessagesProj/jni/twidget/nova";
  widgetArchive = if withTwidgetRust then "libtwidget_rust.a" else "libnova_embed_ffi.a";
  novaCargoDeps = rustPlatform.fetchCargoVendor {
    pname = "forkgram-nova";
    inherit version src;
    cargoRoot = widgetCargoRoot;
    hash = cargoHashes.nova;
  };

  mkNovaArchive =
    {
      abi,
      crossPkgs,
      rustTarget,
      clangTriple,
      targetEnv,
      targetKey,
      overflowChecks,
    }:
    let
      clang = "${llvmBin}/${clangTriple}21-clang";
    in
    crossPkgs.rustPlatform.buildRustPackage {
      pname = "forkgram-nova-${abi}";
      inherit version src;

      sourceRoot = "${src.name}/${widgetCargoRoot}";
      cargoDeps = novaCargoDeps;
      CARGO_BUILD_TARGET = rustTarget;
      doCheck = false;

      env = {
        "CC_${targetEnv}" = clang;
        "CXX_${targetEnv}" = "${clang}++";
        "AR_${targetEnv}" = "${llvmBin}/llvm-ar";
        "CARGO_TARGET_${targetKey}_LINKER" = clang;
        # 32-bit ABIs check integer overflow: a wrapped script size must stop
        # the engine, not go on as a small one.
        CARGO_PROFILE_RELEASE_OVERFLOW_CHECKS = if overflowChecks then "true" else "false";
      };

      buildPhase = ''
        runHook preBuild
        export CARGO_ENCODED_RUSTFLAGS="-Cdebuginfo=0"
        unset RUSTFLAGS

        # `cargo rustc --crate-type staticlib`, as build_nova.sh: the crate is
        # also an rlib, and only this form applies the profile's fat LTO.
        cargo rustc ${if withTwidgetRust then "" else "--package nova_embed_ffi"} --lib --locked --offline \
          --profile release --target ${rustTarget} --crate-type staticlib

        runHook postBuild
      '';

      installPhase = ''
        runHook preInstall
        install -Dm644 target/${rustTarget}/release/${widgetArchive} \
          "$out/${abi}/${widgetArchive}"
        runHook postInstall
      '';
    };

  novaArm64 = mkNovaArchive {
    abi = "arm64-v8a";
    crossPkgs = aarch64AndroidPkgs;
    rustTarget = "aarch64-linux-android";
    clangTriple = "aarch64-linux-android";
    targetEnv = "aarch64_linux_android";
    targetKey = "AARCH64_LINUX_ANDROID";
    overflowChecks = false;
  };

  novaArmv7 = mkNovaArchive {
    abi = "armeabi-v7a";
    crossPkgs = armv7AndroidPkgs;
    rustTarget = "armv7-linux-androideabi";
    clangTriple = "armv7a-linux-androideabi";
    targetEnv = "armv7_linux_androideabi";
    targetKey = "ARMV7_LINUX_ANDROIDEABI";
    overflowChecks = true;
  };

  # build_opus.sh fetches opus's model archive (sha256 pinned in autogen.sh)
  # from media.xiph.org; point it at the prefetched tarball instead.
  opusModelSha = "a5177ec6fb7d15058e99e57029746100121f68e4890b1467d4094aa336b6013e";
  installOpusModel = ''
    mkdir -p "TMessagesProj/jni/prebuild/build/opus-model/${opusModelSha}"
    tar -xzf ${opusModelTarball} -C "TMessagesProj/jni/prebuild/build/opus-model/${opusModelSha}"
  '';

  # Installs the prebuilt bundle into prebuild/lib, replacing the source's
  # build_rust_bundle.sh / build_wallet_engine.sh steps (see
  # telegram-use-prebuilt-rust-bundle.patch). build_all.sh wipes prebuild/lib
  # and prebuild/include first, so this runs from inside it and restores the
  # headers that ship in the source checkout (tinyasr, the MTProto engine,
  # Wallet Engine's generated UniFFI bindings, ...) from saved_include.
  installRustBundle = ''
    prebuild=TMessagesProj/jni/prebuild
    cp -r "$prebuild/include" "$prebuild/saved_include"
    cat > "$prebuild/install_tgrust.sh" <<'EOF'
    #!/usr/bin/env bash
    set -euo pipefail
    source "$(dirname "$0")/common.sh"
    install -Dm644 ${tgrustArm64}/arm64-v8a/libtgrust.a "$LIB_DIR/arm64-v8a/libtgrust.a"
    install -Dm644 ${tgrustArmv7}/armeabi-v7a/libtgrust.a "$LIB_DIR/armeabi-v7a/libtgrust.a"
    install -Dm644 ${novaArm64}/arm64-v8a/${widgetArchive} "$LIB_DIR/arm64-v8a/${widgetArchive}"
    install -Dm644 ${novaArmv7}/armeabi-v7a/${widgetArchive} "$LIB_DIR/armeabi-v7a/${widgetArchive}"
    cp -r "$SCRIPT_DIR/saved_include/." "$INCLUDE_DIR/"
    ${
      if withTwidgetRust then
        ''
          install -Dm644 "$SCRIPT_DIR/../twidget/rust/include/twidget_rust.h" "$INCLUDE_DIR/twidget_rust/twidget_rust.h"
        ''
      else
        ""
    }
    EOF
    chmod +x "$prebuild/install_tgrust.sh"
  '';

  mkSpeechArchives =
    { abi, crossPkgs }:
    crossPkgs.stdenv.mkDerivation {
      pname = "forkgram-speech-${abi}";
      inherit version src;
      strictDeps = true;
      nativeBuildInputs = [
        crossPkgs.buildPackages.cargo
        crossPkgs.buildPackages.rustc
      ];
      env = {
        ABIS = abi;
        ANDROID_SDK_ROOT = "${androidSdk}/share/android-sdk";
        CARGO_NET_OFFLINE = "true";
      };

      buildPhase = ''
        runHook preBuild
        export LIB_DIR="$PWD/speech/lib"
        export INCLUDE_DIR="$PWD/speech/include"
        bash TMessagesProj/jni/prebuild/build_tinylid.sh
        bash TMessagesProj/jni/prebuild/build_tinyasr.sh

        # Adapted from Forkgram's build_tinyasr.sh (GPL-2.0, see repository LICENSE).
        # https://github.com/forkgram/TelegramAndroid/blob/13.3.1.0/TMessagesProj/jni/prebuild/build_tinyasr.sh
        # Keep tinylid's Rust runtime symbols local so they can coexist with the wallet's.
        (
          source TMessagesProj/jni/prebuild/common.sh
          archive="$LIB_DIR/${abi}/libtinylid.a"
          "$NDK_TOOLCHAIN/bin/ld.lld" -r --whole-archive "$archive" -o "$TMPDIR/tinylid.o"
          "$NDK_TOOLCHAIN/bin/llvm-objcopy" --wildcard --keep-global-symbol='tinylid_*' "$TMPDIR/tinylid.o"
          "$NDK_TOOLCHAIN/bin/llvm-ar" rcD "$TMPDIR/libtinylid.a" "$TMPDIR/tinylid.o"
          mv "$TMPDIR/libtinylid.a" "$archive"
        )
        runHook postBuild
      '';

      installPhase = ''
        runHook preInstall
        mv speech "$out"
        runHook postInstall
      '';
      dontFixup = true;
    };

  speechArm64 = mkSpeechArchives {
    abi = "arm64-v8a";
    crossPkgs = aarch64AndroidPkgs;
  };

  speechArmv7 = mkSpeechArchives {
    abi = "armeabi-v7a";
    crossPkgs = armv7AndroidPkgs;
  };

  installSpeechArchives = ''
    prebuild=TMessagesProj/jni/prebuild
    cat > "$prebuild/install_speech_archives.sh" <<'EOF'
    #!/usr/bin/env bash
    set -euo pipefail
    source "$(dirname "$0")/common.sh"
    install -Dm644 -t "$LIB_DIR/arm64-v8a" ${speechArm64}/lib/arm64-v8a/*.a
    install -Dm644 -t "$LIB_DIR/armeabi-v7a" ${speechArmv7}/lib/armeabi-v7a/*.a
    install -Dm644 ${speechArm64}/include/tinyasr/tinyasr.h "$INCLUDE_DIR/tinyasr/tinyasr.h"
    EOF
    chmod +x "$prebuild/install_speech_archives.sh"
  '';
in
{
  inherit
    androidSdk
    installOpusModel
    installRustBundle
    installSpeechArchives
    tlottieArm64
    tlottieArmv7
    tlottieCargoDeps
    novaArm64
    novaArmv7
    novaCargoDeps
    tgrustArm64
    tgrustArmv7
    tgrustCargoDeps
    walletArm64
    walletArmv7
    walletCargoDeps
    ;
}
