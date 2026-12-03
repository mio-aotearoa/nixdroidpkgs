{
  lib,
  fetchgit,
  maven_3_9_14,
}:
let
  version = "1.23.2";
  src = fetchgit {
    url = "https://github.com/jhy/jsoup.git";
    rev = "jsoup-1.23.2";
    hash = "sha256-5SVj76gEU6Obt0h82Lrya5obBuTa6eNnippRh1NXI/Q=";
  };
in
maven_3_9_14.buildMavenPackage {
  pname = "jsoup";
  inherit version src;

  mvnHash = "sha256-kQg30kS9psRmLDYsnqzVOQoeLOzX4rgRm2/jTEorrQw=";
  mvnParameters = "-Dmaven.javadoc.skip=true";
  # maven-jar-plugin 3.5 rejects the 1980-01-01T00:00:00Z epoch that stdenv
  # sets, so pin it just inside the accepted range.
  env = {
    SOURCE_DATE_EPOCH = "315532805";
  };
  mvnFetchExtraArgs = {
    env = {
      SOURCE_DATE_EPOCH = "315532805";
    };
  };

  installPhase = ''
    mkdir -p $out
    mv target/jsoup-${version}.jar $out/jsoup-${version}.jar
    mv pom.xml $out/jsoup-${version}.pom
  '';

  meta = with lib; {
    description = "jsoup_1_23_2 built from source";
    license = licenses.mit;
    sourceProvenance = with sourceTypes; [ fromSource ];
  };
}
