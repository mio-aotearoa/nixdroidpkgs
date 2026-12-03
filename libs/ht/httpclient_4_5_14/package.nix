{
  lib,
  fetchFromGitHub,
  jdk8_headless,
  # Maven 3.9.x itself depends on httpclient 4.5.14, so the source-built
  # httpclient has to be bootstrapped with an older Maven that does not
  # (3.6.3 resolves httpclient 4.0.2). Otherwise the overrides-fromsrc maven
  # repository would need this very derivation to be built.
  maven_3_6_3,
}:
let
  version = "4.5.14";
  src = fetchFromGitHub {
    owner = "apache";
    repo = "httpcomponents-client";
    tag = "rel/v${version}";
    hash = "sha256-WrOA/EQ+Y3HWkYXQgiEdTcfYyZ+16aIJ0HCwiYISxEY=";
  };
in
maven_3_6_3.buildMavenPackage {
  pname = "httpclient";
  inherit version src;

  # 4.5.x still targets Java 6, which needs a JDK 8 toolchain.
  mvnJdk = jdk8_headless;

  # doCheck defaults to true, so the upstream JUnit suites of both modules run.
  mvnHash = "sha256-4p5l9QMCGOTDMQL483kUK9YTP64lRNidu+fX17aTTM4=";
  # TestSSLSocketFactory.testTLSOnly exercises a TLSv1-only server, but the
  # JDK's default security policy disables TLSv1. Point surefire's forked JVM at
  # a security properties file that allows it again so the test can run as-is.
  postPatch = ''
    printf 'jdk.tls.disabledAlgorithms=SSLv3\njdk.tls.legacyAlgorithms=\njdk.certpath.disabledAlgorithms=MD2\n' > "$PWD/tls.properties"
  '';
  mvnParameters = "-pl httpclient,httpmime -am -Dmaven.javadoc.skip=true -DargLine=-Djava.security.properties=$PWD/tls.properties";

  installPhase = ''
    mkdir -p $out
    mv httpclient/target/httpclient-${version}.jar $out/
    mv httpclient/pom.xml $out/httpclient-${version}.pom
    mv httpmime/target/httpmime-${version}.jar $out/
    mv httpmime/pom.xml $out/httpmime-${version}.pom
    mv pom.xml $out/httpcomponents-client-${version}.pom
  '';

  meta = with lib; {
    description = "Apache HttpComponents Client and MIME multipart entity support";
    homepage = "https://hc.apache.org/httpcomponents-client-4.5.x/";
    license = licenses.asl20;
    sourceProvenance = with sourceTypes; [ fromSource ];
    platforms = platforms.unix;
  };
}
