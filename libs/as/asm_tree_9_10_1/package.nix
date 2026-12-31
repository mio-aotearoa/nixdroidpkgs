{
  asm_9_10_1,
  asm_common,
}:
asm_common {
  artifactId = "asm-tree";
  version = "9.10.1";
  srcHash = "sha256-k6lAa7aKv/Q/SRiRYl4NPH7c6Htw0jcOwepGJ8nq0JA=";
  pomHash = "sha256-lj7r3qbi4f8lyQaLZKI44Vhcmfis1FVZWsFZp/UrbEE=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_10_1}/asm-9.10.1.jar"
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
