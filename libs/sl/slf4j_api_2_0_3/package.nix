{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.slf4j";
  artifactId = "slf4j-api";
  version = "2.0.3";
  srcHash = "sha256-wGf9HWOz8VpTK4go6OlXiLObm5Cg0VqMfK1Z4bomZsQ=";
  pomHash = "sha256-GymF3iL9o+52zVZK0Qb7KRtzQ57DxUS+PTJCxveia0Y=";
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
