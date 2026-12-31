{
  maven_source_jar_common,
  apiguardian_api_1_1_2,
  opentest4j_1_3_0,
  junit_platform_commons_1_12_0,
  junit_platform_engine_1_12_0,
  jspecify_1_0_0,
}:
let
  classpath = [
    "${apiguardian_api_1_1_2}/apiguardian-api-1.1.2.jar"
    "${opentest4j_1_3_0}/opentest4j-1.3.0.jar"
    "${junit_platform_commons_1_12_0}/junit-platform-commons-1.12.0.jar"
    "${junit_platform_engine_1_12_0}/junit-platform-engine-1.12.0.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.junit.platform";
  artifactId = "junit-platform-launcher";
  version = "1.12.0";
  srcHash = "sha256-Qu6nvU4C59ew5jOvzFeK08gtXm3PAuMFEx9b2/R0zWc=";
  pomHash = "sha256-pv0daateHQ5I6YYefO4CPe7k0PfeZH3HTQJH1j746Vs=";
  release = "8";
  inherit classpath;
  testClasspath = classpath;
  testClass = "JunitPlatformLauncherTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.junit.platform.engine.discovery.DiscoverySelectors;
    import org.junit.platform.launcher.core.LauncherDiscoveryRequestBuilder;

    public class JunitPlatformLauncherTest {
        @Test
        public void testLauncherRequest() {
            assertNotNull(LauncherDiscoveryRequestBuilder.request()
                .selectors(DiscoverySelectors.selectClass("java.lang.String"))
                .build());
        }
    }
  '';
}
