{
  lib,
  fetchgit,
  maven_3_9_14,
}:
let
  version = "1.22.2";
  src = fetchgit {
    url = "https://github.com/jhy/jsoup.git";
    rev = "jsoup-1.22.2";
    hash = "sha256-Kb+KoGNghAJgEiTX2S+YUYjJTooJvTuZE9wUyWYNbqE=";
  };
in
maven_3_9_14.buildMavenPackage {
  pname = "jsoup";
  inherit version src;

  mvnHash = "sha256-Pp01MKwsaLAAUgqVWQ5646ewt8PjST/YAEVCbVAXGs0=";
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
    description = "jsoup_1_22_2 built from source";
    license = licenses.mit;
    sourceProvenance = with sourceTypes; [ fromSource ];
  };
}
