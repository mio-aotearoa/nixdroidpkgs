{
  lib,
  fetchgit,
  jdk8_headless,
  maven_3_9_14,
}:
let
  version = "3.6.1";
  src = fetchgit {
    url = "https://github.com/apache/commons-math.git";
    rev = "MATH_3_6_1";
    hash = "sha256-NslPIw9kksS4AeHQ5PlOhHiBivj0gQO/voZz0/kIycw=";
  };
in
maven_3_9_14.buildMavenPackage {
  pname = "commons-math3";
  inherit version src;
  # FastMathTest asserts FastMath covers every StrictMath method; JDK 9+ added
  # floorDiv/floorMod(long,int), so the upstream suite only passes on JDK 8.
  mvnJdk = jdk8_headless;

  mvnHash = "sha256-o0rDRRyAluOafHsY9jqr9roiBjymoXhaqo/iti/w1j4=";

  postPatch = ''
    substituteInPlace pom.xml \
      --replace-fail "<maven.compiler.source>1.5</maven.compiler.source>" "<maven.compiler.source>8</maven.compiler.source>" \
      --replace-fail "<maven.compiler.target>1.5</maven.compiler.target>" "<maven.compiler.target>8</maven.compiler.target>"
  '';

  # apache-rat would scan the .m2 repository copied next to the sources, the
  # animal-sniffer API check needs org.codehaus.mojo.signature:java80 which is
  # no longer on Maven Central, and the pinned jacoco 0.7.5 agent crashes the
  # JDK 11 test JVM. None of those affect the upstream tests themselves.
  mvnParameters = "-Dmaven.javadoc.skip=true -Drat.skip=true -Danimal.sniffer.skip=true -Djacoco.skip=true";

  installPhase = ''
    mkdir -p $out
    mv target/commons-math3-${version}.jar $out/commons-math3-${version}.jar
    mv pom.xml $out/commons-math3-${version}.pom
  '';

  meta = with lib; {
    description = "commons_math3_3_6_1 built from source";
    license = licenses.mit;
    sourceProvenance = with sourceTypes; [ fromSource ];
  };
}
