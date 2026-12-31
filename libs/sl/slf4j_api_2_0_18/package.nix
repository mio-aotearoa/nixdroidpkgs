{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.slf4j";
  artifactId = "slf4j-api";
  version = "2.0.18";
  srcHash = "sha256-GS4AfPfyvkHUBXTkRSH8C3zlXgHxPb4PqHB8iuMykHU=";
  pomHash = "sha256-bCx/LAJ3TMK3thn70t94c82tKXGJJuRHVLh/cNHrQ8s=";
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
