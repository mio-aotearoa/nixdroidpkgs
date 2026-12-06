{
  gradle-packages,
  gradle-from-source,
  gradle_9_9_2,
  jdk8_headless,
  jdk11_headless,
  jdk17_headless,
  jdk21_headless,
  jdk25_headless,
  stdenv,
}:
if stdenv.hostPlatform.isDarwin then
  (gradle-packages.mkGradle {
    version = "9.9.3";
    hash = "sha256-TyE1t0HycqzIjBaKUiAqCmP87uDNYe51PaeWlM0rHks=";
    defaultJava = jdk25_headless;
  }).wrapped
else
  gradle-from-source {
    version = "9.9.3";
    hash = "sha256-B6dCueWp4L0TqG9bTFMXGzh5JspTOSlD1nuYv4fw3M4=";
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
    bootstrapGradle = gradle_9_9_2;
    configureOnDemand = true;
    postPatch = ''
      substituteInPlace gradle.properties \
        --replace-fail 'org.gradle.isolated-projects=true' 'org.gradle.isolated-projects=false' \
        --replace-fail 'org.gradle.configuration-cache=true' 'org.gradle.configuration-cache=false'
    '';
  }
