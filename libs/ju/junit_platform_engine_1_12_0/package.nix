{
  maven_source_jar_common,
  apiguardian_api_1_1_2,
  opentest4j_1_3_0,
  junit_platform_commons_1_12_0,
  jspecify_1_0_0,
}:
let
  classpath = [
    "${apiguardian_api_1_1_2}/apiguardian-api-1.1.2.jar"
    "${opentest4j_1_3_0}/opentest4j-1.3.0.jar"
    "${junit_platform_commons_1_12_0}/junit-platform-commons-1.12.0.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.junit.platform";
  artifactId = "junit-platform-engine";
  version = "1.12.0";
  srcHash = "sha256-BU4E6+HfUmjKwyGzDx74bw4yoFnscabza40ORFGKUVc=";
  pomHash = "sha256-YDWq+99vKv+4yrECeavmkWZUh3bQ79gjQlyng9OJgUg=";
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
