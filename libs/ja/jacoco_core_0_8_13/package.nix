{
  maven_source_jar_common,
  asm_9_7_1,
  asm_commons_9_7_1,
  asm_tree_9_7_1,
}:
let
  classpath = [
    "${asm_9_7_1}/asm-9.7.1.jar"
    "${asm_commons_9_7_1}/asm-commons-9.7.1.jar"
    "${asm_tree_9_7_1}/asm-tree-9.7.1.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.jacoco";
  artifactId = "org.jacoco.core";
  version = "0.8.13";
  srcHash = "sha256-XrxOcKC2rFS+jLtqUm3IkEEj1/K9RVMjnckHaJgAjlo=";
  pomHash = "sha256-73/2F3zZcB1QXv6C9N1P6l5fcssEesK088qitBbaD08=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "JacocoCoreTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.jacoco.core.tools.ExecFileLoader;

    public class JacocoCoreTest {
        @Test
        public void testExecFileLoader() throws Exception {
            assertNotNull(new ExecFileLoader());
        }
    }
  '';
}
