{
  asm_9_11_1,
  asm_tree_9_11_1,
  asm_common,
}:
asm_common {
  artifactId = "asm-commons";
  version = "9.11.1";
  srcHash = "sha256-OkMlNNM77ZFBLG3Pi3WAXiHFo2CETAH0jaubtortsxQ=";
  pomHash = "sha256-JObFFqudpXrRFzacjpFdEGo5ec2wrEEkkBDX1dflWwE=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_11_1}/asm-9.11.1.jar"
    "${asm_tree_9_11_1}/asm-tree-9.11.1.jar"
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
