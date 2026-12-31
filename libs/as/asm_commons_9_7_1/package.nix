{
  asm_9_7_1,
  asm_tree_9_7_1,
  asm_common,
}:
asm_common {
  artifactId = "asm-commons";
  version = "9.7.1";
  srcHash = "sha256-or07pWPF8uGe6mbfmUN++B1poNyz3vBwKEQqJzotpWI=";
  pomHash = "sha256-C/HTHaDJ+djtwvJ9u/279z8acVtyzS+ijz8ZWZTXStE=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_7_1}/asm-9.7.1.jar"
    "${asm_tree_9_7_1}/asm-tree-9.7.1.jar"
  ];
  testClass = "AsmCommonsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.objectweb.asm.commons.Method;

    public class AsmCommonsTest {
        @Test
        public void testMethodDescriptor() {
            Method method = new Method("foo", "()V");
            assertEquals("foo", method.getName());
            assertEquals("()V", method.getDescriptor());
        }
    }
  '';
}
