{
  gradle-packages,
  gradle-from-source,
  gradle_9_8_1,
  jdk8_headless,
  jdk11_headless,
  jdk17_headless,
  jdk21_headless,
  jdk25_headless,
  stdenv,
}:
if stdenv.hostPlatform.isDarwin then
  (gradle-packages.mkGradle {
    version = "9.8.2";
    hash = "sha256-Ib1dot5JtkKQQHfzjA79x3eOkrPtCIk5LcphuX44lgc=";
    defaultJava = jdk25_headless;
  }).wrapped
else
  gradle-from-source {
    version = "9.8.2";
    hash = "sha256-+zfbK+80kztxRzd/asHJ+ZqX4tUavVcrSVhSlryRNHw=";
    lockFile = ./gradle.lock;
    defaultJava = jdk25_headless;
    buildJdk = jdk25_headless;
    javaToolchains = [
      jdk8_headless
      jdk11_headless
      jdk17_headless
      jdk21_headless
      jdk25_headless
    ];
    bootstrapGradle = gradle_9_8_1;
    configureOnDemand = true;
    postPatch = ''
      substituteInPlace gradle.properties \
        --replace-fail 'org.gradle.isolated-projects=true' 'org.gradle.isolated-projects=false' \
        --replace-fail 'org.gradle.configuration-cache=true' 'org.gradle.configuration-cache=false'
    '';
  }
