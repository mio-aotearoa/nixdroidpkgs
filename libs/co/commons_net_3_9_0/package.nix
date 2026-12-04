{
  lib,
  fetchgit,
  maven_3_9_14,
}:
let
  version = "3.9.0";
  src = fetchgit {
    url = "https://github.com/apache/commons-net.git";
    rev = "rel/commons-net-3.9.0";
    hash = "sha256-T8/y1QVu2LQRe3M3Z6ngUesbHJpIxbJFV2XmtmfdCJI=";
  };
in
maven_3_9_14.buildMavenPackage {
  pname = "commons-net";
  inherit version src;

  mvnHash = "sha256-M6gmut98Zw7D9vwKHC69RrK1N7rC8OcV3FA78wQzIFE=";

  # apache-rat would scan the .m2 repository copied next to the sources.
  mvnParameters = "-Dmaven.javadoc.skip=true -Drat.skip=true";

  installPhase = ''
    mkdir -p $out
    mv target/commons-net-3.9.0.jar $out/commons-net-3.9.0.jar
    mv pom.xml $out/commons-net-3.9.0.pom

  '';

  meta = with lib; {
    description = "commons_net_3_9_0 built from source";
    license = licenses.mit;
    sourceProvenance = with sourceTypes; [ fromSource ];
  };
}
