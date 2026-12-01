{
  lib,
  stdenv,
  fetchFromGitHub,
  gradle_9_7_1,
  jdk21_headless,
  androidSdkBuilder,
  writableTmpDirAsHomeHook,
}:
let
  androidSdk = androidSdkBuilder (s: [
    s.cmdline-tools-latest
    s.platform-tools
    s.platforms-android-36
    s.build-tools-36-0-0
  ]);

  gradle = gradle_9_7_1;
in
stdenv.mkDerivation (finalAttrs: {
  pname = "quackjs-java-m2";
  version = "0.1.4";

  src = fetchFromGitHub {
    owner = "MorpheApp";
    repo = "quackjs-java";
    tag = "v${finalAttrs.version}";
    hash = "sha256-1AnKx1enSR9Mnd58ZzdEO8TKeQrd93FOqqtpovCuS44=";
  };

  gradleBuildTask = "publish";
  gradleUpdateTask = "buildEnvironment ${finalAttrs.gradleBuildTask}";

  mitmCache = gradle.fetchDeps {
    pname = "quackjs-java";
    attrPath = "quackjs-java-m2_0_1_4";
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

  postUnpack = ''
    substituteInPlace "$sourceRoot/core/build.gradle.kts" \
      --replace-fail \
      'url = uri("https://maven.pkg.github.com/MorpheApp/quackjs-java")' \
      'url = uri("file://" + rootProject.projectDir.resolve("build/m2").absolutePath)'
    substituteInPlace "$sourceRoot/core/build.gradle.kts" \
      --replace-fail \
      $'            credentials {\n                username = System.getenv("GITHUB_ACTOR")\n                password = System.getenv("GITHUB_TOKEN")\n            }' \
      ""
  '';

  preConfigure = ''
    export ANDROID_USER_HOME="$HOME/.android"
    mkdir -p "$ANDROID_USER_HOME"
    echo "sdk.dir=${androidSdk}/share/android-sdk" > local.properties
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
    mv build/m2/* "$out/"
    runHook postInstall
  '';

  meta = with lib; {
    description = "QuackJS Java pre-built to local maven repo";
    homepage = "https://github.com/MorpheApp/quackjs-java";
    license = licenses.gpl3Only;
    platforms = platforms.unix;
  };
})
