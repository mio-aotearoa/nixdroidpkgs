{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.slf4j";
  artifactId = "slf4j-api";
  version = "2.0.19";
  srcHash = "sha256-VlOGGkSzhl3WotQsCnyVNWjAbE42qbFyMo0DQemqq0E=";
  pomHash = "sha256-sEpIQ+qimWaAfMlQip8lE/pWPQ0HlMsO3WqNLI9GINA=";
  testClass = "Slf4jApiTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.slf4j.Logger;
    import org.slf4j.LoggerFactory;

    public class Slf4jApiTest {
        @Test
        public void testGetLogger() {
            Logger logger = LoggerFactory.getLogger("test");
            assertNotNull(logger);
        }
    }
  '';
}
