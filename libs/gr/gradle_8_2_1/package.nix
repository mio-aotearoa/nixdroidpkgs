{
  jdk8_headless,
  jdk11_headless,
  jdk17_headless,
  gradle_8_2,
  gradle-from-source,
  stdenv,
  gradle-packages,
}:
if stdenv.hostPlatform.isDarwin then
  (gradle-packages.mkGradle {
    version = "8.2.1";
    hash = "sha256-A+wXbTiPKqmd78rcOsat+N0rzlFFoSlllTfAh03qWtE=";
    defaultJava = jdk17_headless;
  }).wrapped
else
  gradle-from-source {
    version = "8.2.1";
    hash = "sha256-SmjXQvyAbWYu9PEh9NGvdQ0IAOkLQcXFq/8SpWkt6Cg=";
    # 8.2.1 is a patch release of 8.2, so reuse the merged build-time lock
    # (gradle_8_1 + more.gradle.lock) from gradle_8_2 rather than
    # regenerating it; no build-time dependency differs.
    lockFile = gradle_8_2.unwrapped.passthru.lockFile;
    defaultJava = jdk17_headless;
    buildJdk = jdk11_headless;
    javaToolchains = [
      jdk8_headless
      jdk11_headless
      jdk17_headless
    ];
    bootstrapGradle = gradle_8_2;
    relaxJavaVendor = true;
  }
