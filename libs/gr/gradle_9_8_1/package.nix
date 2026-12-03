{
  gradle-packages,
  gradle-from-source,
  gradle_9_8_0,
  jdk8_headless,
  jdk11_headless,
  jdk17_headless,
  jdk21_headless,
  jdk25_headless,
  stdenv,
}:
if stdenv.hostPlatform.isDarwin then
  (gradle-packages.mkGradle {
    version = "9.8.1";
    hash = "sha256-3OdvVfjiUaOh8TDrEg8ws9Jx3it2ybBynTFrWhttwB8=";
    defaultJava = jdk25_headless;
  }).wrapped
else
  gradle-from-source {
    version = "9.8.1";
    hash = "sha256-i0o6Vv2xR5xuMqg8UWBHN9ZSLpWFxdODvy1uIBsH8uA=";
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
    bootstrapGradle = gradle_9_8_0;
    configureOnDemand = true;
    postPatch = ''
      substituteInPlace gradle.properties \
        --replace-fail 'org.gradle.isolated-projects=true' 'org.gradle.isolated-projects=false' \
        --replace-fail 'org.gradle.configuration-cache=true' 'org.gradle.configuration-cache=false'
    '';
  }
