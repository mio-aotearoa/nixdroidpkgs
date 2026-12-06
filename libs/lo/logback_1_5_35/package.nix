{
  lib,
  fetchgit,
  jdk17_headless,
  maven_3_9_14,
}:
let
  version = "1.5.35";
  src = fetchgit {
    url = "https://github.com/qos-ch/logback.git";
    rev = "v_1.5.35";
    hash = "sha256-eJY4XG6oMNEWIsG5We/L9Kqw5Nt7OI5aUedG9XaRcQc=";
  };
in
maven_3_9_14.buildMavenPackage {
  pname = "logback";
  inherit version src;
  mvnJdk = jdk17_headless;

  mvnHash = "sha256-XLwLXES3BpdkGb6iwNJFtHxIXb4NxMNDh4yWArdif90=";
  # SMTPAppender_GreenTest.html parses the generated XHTML with the W3C DTD,
  # which needs network access, so skip that method. -Dtest overrides the
  # per-module surefire excludes, so re-exclude them explicitly.
  mvnParameters =
    "-Dmaven.javadoc.skip=true -Dsurefire.failIfNoSpecifiedTests=false -Dtest='"
    + "!SMTPAppender_GreenTest#html,!module-info,"
    + "!**/All*Test,!**/PackageTest,!**/ConsoleAppenderTest,"
    + "!ch.qos.logback.core.blackbox.rolling.helper.JDKOnlyCompressTest,"
    + "!**/test_osgi/BundleTest,"
    + "!org.slf4j.implTest.MultithreadedInitializationTest,"
    + "!org.slf4j.implTest.InitializationOutputTest,"
    + "!ch.qos.logback.classic.util.ContextInitializerTest,"
    + "!ch.qos.logback.classic.spi.InvocationTest,"
    + "!ch.qos.logback.classic.issue.github450.SLF4JIssue450Test,"
    + "!ch.qos.logback.classic.blackbox.WithOlderCoreVersionCheckTest,"
    + "!**/*Xest'";

  installPhase = ''
    mkdir -p $out
    mv logback-core/target/logback-core-${version}.jar $out/logback-core-${version}.jar || true
    mv logback-core/pom.xml $out/logback-core-${version}.pom || true
    mv logback-classic/target/logback-classic-${version}.jar $out/logback-classic-${version}.jar || true
    mv logback-classic/pom.xml $out/logback-classic-${version}.pom || true
  '';

  meta = with lib; {
    description = "logback_1_5_35 built from source";
    license = licenses.asl20;
    sourceProvenance = with sourceTypes; [ fromSource ];
  };
}
