{
  maven_source_jar_common,
  ant_1_10_15,
  jacoco_core_0_8_13,
  jacoco_report_0_8_13,
  jacoco_agent_0_8_13,
}:
let
  classpath = [
    "${ant_1_10_15}/share/ant/lib/ant.jar"
    "${jacoco_core_0_8_13}/org.jacoco.core-0.8.13.jar"
    "${jacoco_report_0_8_13}/org.jacoco.report-0.8.13.jar"
    "${jacoco_agent_0_8_13}/org.jacoco.agent-0.8.13.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.jacoco";
  artifactId = "org.jacoco.ant";
  version = "0.8.13";
  srcHash = "sha256-P0QUGT0qZUnqd7XhAyvkiyAwc3vOUUpuxQ5PWhy2t/w=";
  pomHash = "sha256-I4tCPVxuZQ9LQPF1T42iYQDHpzYz5d1RKIxzgHRj744=";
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
