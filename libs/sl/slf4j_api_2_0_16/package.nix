{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.slf4j";
  artifactId = "slf4j-api";
  version = "2.0.16";
  srcHash = "sha256-2TitVpU9Zb0IBvddF1NfoysfxQeAUSEuCwEPaexD+Ms=";
  pomHash = "sha256-saAPWxxNvmK4BdZdI5Eab3cGOInXyx6G/oOJ1hkEc/c=";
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
