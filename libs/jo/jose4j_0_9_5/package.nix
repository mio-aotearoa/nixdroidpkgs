{
  lib,
  fetchgit,
  jdk17_headless,
  maven_3_9_14,
}:
let
  version = "0.9.5";
  src = fetchgit {
    url = "https://bitbucket.org/b_c/jose4j.git";
    rev = "jose4j-${version}";
    hash = "sha256-JP+n2qbzlGYnMatT9BFkukBZCF4Kvr5qbPB5pc3618w=";
  };
in
maven_3_9_14.buildMavenPackage {
  pname = "jose4j";
  inherit version src;

  # Upstream targets Java 7 (rejected by JDK 20+) but its EdDSA support needs
  # the EdECKey API from JDK 15, so build with JDK 17.
  mvnJdk = jdk17_headless;

  # doCheck defaults to true, so the upstream JUnit suite runs as part of the
  # build instead of being skipped.
  mvnHash = "sha256-CAdzCbutNAwgdIecA/PtQ2OG3j+ilhmf9TLeec1ebFg=";
  mvnParameters = "-Dmaven.javadoc.skip=true";

  installPhase = ''
    mkdir -p $out
    mv target/jose4j-${version}.jar $out/
    mv pom.xml $out/jose4j-${version}.pom
  '';

  meta = with lib; {
    description = "Implementation of the JOSE specification suite (JWS, JWE and JWK) and JWT";
    homepage = "https://bitbucket.org/b_c/jose4j/";
    license = licenses.asl20;
    sourceProvenance = with sourceTypes; [ fromSource ];
    platforms = platforms.unix;
  };
}
