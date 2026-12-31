{
  maven_source_jar_common,
  slf4j_api_2_0_18,
}:
let
  classpath = [ "${slf4j_api_2_0_18}/slf4j-api-2.0.18.jar" ];
in
maven_source_jar_common {
  groupId = "org.slf4j";
  artifactId = "slf4j-simple";
  version = "2.0.18";
  srcHash = "sha256-l39ja8kNyHnFbNa2FYq/Dud6b0YZqyM0J4Gic7dDeGs=";
  pomHash = "sha256-Pujj8RjAy41D7iyW2Q2CXGnYSSP0muShTVM6AHAkuZk=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "Slf4jSimpleTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.slf4j.LoggerFactory;

    public class Slf4jSimpleTest {
        @Test
        public void testGetLogger() {
            assertNotNull(LoggerFactory.getLogger("test"));
        }
    }
  '';
}
