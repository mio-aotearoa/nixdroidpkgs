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
  version = "1.12.0";
  srcHash = "sha256-fks/GrlrtodmTybVwluTILkMbn/zGByyyt0w46vdR8Y=";
  pomHash = "sha256-CphOX13svku5CoKYBBm62NZ+dm274CK5xy6E4sTsL+4=";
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
