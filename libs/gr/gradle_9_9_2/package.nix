{
  gradle-packages,
  gradle-from-source,
  gradle_9_8_2,
  jdk8_headless,
  jdk11_headless,
  jdk17_headless,
  jdk21_headless,
  jdk25_headless,
  stdenv,
}:
if stdenv.hostPlatform.isDarwin then
  (gradle-packages.mkGradle {
    version = "9.9.2";
    hash = "sha256-lx/NcVDKS6BIUsCyyg0tCrlGjhSwNHPqsZUogJkUx2s=";
    defaultJava = jdk25_headless;
  }).wrapped
else
  gradle-from-source {
    version = "9.9.2";
    hash = "sha256-9CsTlaVRYZRl5llUd9Gw09+jOzczw5Fpd8QCOOdMAWI=";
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
    bootstrapGradle = gradle_9_8_2;
    configureOnDemand = true;
    postPatch = ''
      substituteInPlace gradle.properties \
        --replace-fail 'org.gradle.isolated-projects=true' 'org.gradle.isolated-projects=false' \
        --replace-fail 'org.gradle.configuration-cache=true' 'org.gradle.configuration-cache=false'
    '';
  }
