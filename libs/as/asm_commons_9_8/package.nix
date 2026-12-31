{
  asm_9_8,
  asm_tree_9_8,
  asm_common,
}:
asm_common {
  artifactId = "asm-commons";
  version = "9.8";
  srcHash = "sha256-or07pWPF8uGe6mbfmUN++B1poNyz3vBwKEQqJzotpWI=";
  pomHash = "sha256-95PnjwH3A3F9CUcuVs3yEv4piXDIguIRbo5Un7bRQMI=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_8}/asm-9.8.jar"
    "${asm_tree_9_8}/asm-tree-9.8.jar"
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
