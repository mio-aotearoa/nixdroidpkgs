{
  maven_source_jar_common,
  apiguardian_api_1_1_2,
  jspecify_1_0_0,
}:
let
  classpath = [
    "${apiguardian_api_1_1_2}/apiguardian-api-1.1.2.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.junit.platform";
  artifactId = "junit-platform-commons";
  version = "1.13.3";
  srcHash = "sha256-i/JTPclnSZu7lXp7HNC+RxoHlNjXkvy0fGY5Pt+mZQM=";
  pomHash = "sha256-8DzdBrvQUhqlwlI20iAup4caOmajwFcDQFNORENpyXI=";
  release = "8";
  inherit classpath;
  testClasspath = classpath;
  testClass = "JunitPlatformCommonsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.junit.platform.commons.util.StringUtils;

    public class JunitPlatformCommonsTest {
        @Test
        public void testIsBlank() {
            assertTrue(StringUtils.isBlank(" "));
            assertFalse(StringUtils.isBlank("x"));
        }
    }
  '';
}
