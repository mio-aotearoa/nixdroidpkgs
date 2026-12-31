{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.jacoco";
  artifactId = "org.jacoco.agent";
  version = "0.8.13";
  srcHash = "sha256-wjzcbAkpQ1n37BVZeRqU4lUOz6u+WFcdAjGLKBEgD5w=";
  pomHash = "sha256-auuUf988z1Qlydq41oPWu+MPCSjEWnAuYlWMblXmRLc=";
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
