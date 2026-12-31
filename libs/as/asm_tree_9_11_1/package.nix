{
  asm_9_11_1,
  asm_common,
}:
asm_common {
  artifactId = "asm-tree";
  version = "9.11.1";
  srcHash = "sha256-IDYEE26l8RaiYaoQpBXSWo50iXdJwSjlMoU+xKdIxXI=";
  pomHash = "sha256-w3JQSGA/fJxokcJSuVpVhTIKqCGh48COwAgmwLl9X/c=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_11_1}/asm-9.11.1.jar"
  ];
  testClass = "AsmTreeTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.objectweb.asm.Opcodes;
    import org.objectweb.asm.tree.ClassNode;

    public class AsmTreeTest {
        @Test
        public void testClassNode() {
            ClassNode node = new ClassNode();
            node.version = Opcodes.V1_8;
            assertEquals(Opcodes.V1_8, node.version);
        }
    }
  '';
}
