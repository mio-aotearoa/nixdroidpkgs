{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.slf4j";
  artifactId = "slf4j-api";
  version = "1.7.25";
  srcHash = "sha256-xLyTGApPCs7sOwV6JRSr4Ep58GwXS77ZEKKvsie3k2Y=";
  pomHash = "sha256-fNnXoLXZPf1GGhSIkbQ1Cc9AOpx/n7SQYNNVTfHIHh4=";
  jarExcludes = [ "org/slf4j/impl" ];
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
