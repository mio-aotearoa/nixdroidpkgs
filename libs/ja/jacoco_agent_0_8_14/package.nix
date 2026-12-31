{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.jacoco";
  artifactId = "org.jacoco.agent";
  version = "0.8.14";
  srcHash = "sha256-imQ7dJ3rJV16QsRFwwU8nsJj4nEDvs2q+Izt2kQ1clU=";
  pomHash = "sha256-lD537VzLma7rP+VkP+paY29vgo45WPhgX0Jt3Jr6uMk=";
  testClass = "JacocoAgentTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.jacoco.agent.AgentJar;

    public class JacocoAgentTest {
        @Test
        public void testAgentJarClass() {
            assertNotNull(AgentJar.class);
        }
    }
  '';
}
