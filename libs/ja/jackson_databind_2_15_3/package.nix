{
  lib,
  fetchgit,
  jdk11_headless,
  maven_3_9_14,
}:
let
  version = "2.15.3";
  src = fetchgit {
    url = "https://github.com/FasterXML/jackson-databind.git";
    rev = "jackson-databind-2.15.3";
    hash = "sha256-ttxL9WE9r1G+ADKpoqdPz4OfUzKtFsUkCv8oQD9XuL8=";
  };
in
maven_3_9_14.buildMavenPackage {
  pname = "jackson-databind";
  inherit version src;

  # The 2.15 test suite assumes a JDK where java.base is not strongly
  # encapsulated and the Security Manager still exists, so run it on JDK 11.
  mvnJdk = jdk11_headless;

  # doCheck defaults to true, so the upstream JUnit test suite runs.
  mvnHash = "sha256-YnDyooLLohHtdDtAYHRA2AzU1yGCtHp7ymfjfsWxhq8=";

  # -Dtest overrides the pom's surefire excludes, so re-exclude upstream's
  # known-failing package explicitly. The two inet-address tests resolve
  # google.com, which is unavailable in the Nix build sandbox, so skip just
  # those methods.
  mvnParameters = "-Dmaven.javadoc.skip=true -Dtest='!**/failing/**,!**/JDKTypeSerializationTest#testInetAddress,!**/JDKStringLikeTypeDeserTest#testInetAddress'";

  installPhase = ''
    mkdir -p $out
    mv target/jackson-databind-2.15.3.jar $out/jackson-databind-2.15.3.jar
    mv pom.xml $out/jackson-databind-2.15.3.pom

  '';

  meta = with lib; {
    description = "jackson_databind_2_15_3 built from source";
    license = licenses.mit;
    sourceProvenance = with sourceTypes; [ fromSource ];
  };
}
