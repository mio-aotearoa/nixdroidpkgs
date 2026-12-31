{
  maven_source_jar_common,
  apiguardian_api_1_1_2,
  opentest4j_1_3_0,
  junit_platform_commons_1_13_4,
}:
let
  classpath = [
    "${apiguardian_api_1_1_2}/apiguardian-api-1.1.2.jar"
    "${opentest4j_1_3_0}/opentest4j-1.3.0.jar"
    "${junit_platform_commons_1_13_4}/junit-platform-commons-1.13.4.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.junit.jupiter";
  artifactId = "junit-jupiter-api";
  version = "5.13.4";
  srcHash = "sha256-xtMzJf+kcwe3lcE8sifwAkF+6/CSfkBIcVnFOTjyeT4=";
  pomHash = "sha256-xWBTV9MRgTZCxABEHgR7ynF8rcFXs/5+GJhbxv8jLls=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "JunitJupiterApiTest";
  testSource = ''
    import org.junit.Test;
    import org.junit.jupiter.api.Assertions;

    public class JunitJupiterApiTest {
        @Test
        public void testAssertions() {
            Assertions.assertEquals(2, 1 + 1);
        }
    }
  '';
}
