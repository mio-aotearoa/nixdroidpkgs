{
  maven_source_jar_common,
  apiguardian_api_1_1_2,
  opentest4j_1_3_0,
  junit_platform_commons_1_13_3,
  jspecify_1_0_0,
}:
let
  classpath = [
    "${apiguardian_api_1_1_2}/apiguardian-api-1.1.2.jar"
    "${opentest4j_1_3_0}/opentest4j-1.3.0.jar"
    "${junit_platform_commons_1_13_3}/junit-platform-commons-1.13.3.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.junit.platform";
  artifactId = "junit-platform-engine";
  version = "1.13.3";
  srcHash = "sha256-39veIIymkDOhpab0YM0sTyVu0OBbvjvR4B9uFPuQRos=";
  pomHash = "sha256-zsTGtvETYww1W8+Yk3ltgCokl4v0ABt4XFKOWeFmZ8s=";
  release = "8";
  inherit classpath;
  testClasspath = classpath;
  testClass = "JunitPlatformEngineTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.junit.platform.engine.discovery.DiscoverySelectors;

    public class JunitPlatformEngineTest {
        @Test
        public void testSelectClass() {
            assertNotNull(DiscoverySelectors.selectClass("java.lang.String"));
        }
    }
  '';
}
