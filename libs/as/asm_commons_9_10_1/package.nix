{
  asm_9_10_1,
  asm_tree_9_10_1,
  asm_common,
}:
asm_common {
  artifactId = "asm-commons";
  version = "9.10.1";
  srcHash = "sha256-om5VED4JSg9t91p7XleL17Stc6vSZBsPoqyX23BkGQY=";
  pomHash = "sha256-zrLEPzonPbiK+GUtie1jEvPpGhoeD/xveCMWknjPeVw=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_10_1}/asm-9.10.1.jar"
    "${asm_tree_9_10_1}/asm-tree-9.10.1.jar"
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
