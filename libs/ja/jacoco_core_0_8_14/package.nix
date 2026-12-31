{
  maven_source_jar_common,
  asm_9_8,
  asm_commons_9_8,
  asm_tree_9_8,
}:
let
  classpath = [
    "${asm_9_8}/asm-9.8.jar"
    "${asm_commons_9_8}/asm-commons-9.8.jar"
    "${asm_tree_9_8}/asm-tree-9.8.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.jacoco";
  artifactId = "org.jacoco.core";
  version = "0.8.14";
  srcHash = "sha256-FVD9UIHs0sKtBTmUwj2RpM723L7UxNrJUTDn11+pzTw=";
  pomHash = "sha256-e3W64sF3mvVENpgzr+HWj1o5VekdFmyxnf+IZTSxrWw=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "JacocoCoreTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.jacoco.core.tools.ExecFileLoader;

    public class JacocoCoreTest {
        @Test
        public void testExecFileLoader() {
            assertNotNull(new ExecFileLoader());
        }
    }
  '';
}
