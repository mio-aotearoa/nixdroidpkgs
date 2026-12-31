{
  maven_source_jar_common,
  ant_1_10_15,
  jacoco_core_0_8_14,
  jacoco_report_0_8_14,
  jacoco_agent_0_8_14,
}:
let
  classpath = [
    "${ant_1_10_15}/share/ant/lib/ant.jar"
    "${jacoco_core_0_8_14}/org.jacoco.core-0.8.14.jar"
    "${jacoco_report_0_8_14}/org.jacoco.report-0.8.14.jar"
    "${jacoco_agent_0_8_14}/org.jacoco.agent-0.8.14.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.jacoco";
  artifactId = "org.jacoco.ant";
  version = "0.8.14";
  srcHash = "sha256-xqfnG4uAo/UdGRUwks+xrT9ZhcFlP/hkcQ/1s+a9J6Y=";
  pomHash = "sha256-L8jktUIWP+7zRetZ6Ji8697hb2XfQDAwMtkgYkJ7FaU=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "JacocoAntTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.apache.tools.ant.Task;
    import org.jacoco.ant.AgentTask;

    public class JacocoAntTest {
        @Test
        public void testAgentTaskExtendsTask() {
            assertTrue(Task.class.isAssignableFrom(AgentTask.class));
        }
    }
  '';
}
