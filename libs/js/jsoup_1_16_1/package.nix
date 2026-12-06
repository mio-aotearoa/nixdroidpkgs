{
  lib,
  fetchFromGitHub,
  maven_3_9_14,
}:
let
  version = "1.16.1";
  src = fetchFromGitHub {
    owner = "jhy";
    repo = "jsoup";
    tag = "jsoup-${version}";
    hash = "sha256-cIEEHIlaKXIuqja+XNA+5q3H+MMNSuuKcP4Z2wCDxwA=";
  };
in
maven_3_9_14.buildMavenPackage {
  pname = "jsoup";
  inherit version src;

  # doCheck defaults to true, so the upstream JUnit 5 test suite runs.
  mvnHash = "sha256-pd3kmXQ+YlYDWG1caWUR2NVyw3OLnd4QVLgVSiNi0eM=";

  mvnParameters = "-Dmaven.javadoc.skip=true";

  installPhase = ''
    mkdir -p $out
    mv target/jsoup-${version}.jar $out/
    mv pom.xml $out/jsoup-${version}.pom
  '';

  meta = with lib; {
    description = "Java HTML Parser";
    homepage = "https://jsoup.org/";
    license = licenses.mit;
    sourceProvenance = with sourceTypes; [ fromSource ];
  };
}
