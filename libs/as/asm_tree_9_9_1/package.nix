{
  asm_9_9_1,
  asm_common,
}:
asm_common {
  artifactId = "asm-tree";
  version = "9.9.1";
  srcHash = "sha256-nR/iYfodKZBMqdvHaHg5bna8IlGRZ2qMFq0maaIFMho=";
  pomHash = "sha256-Z/7kRrpRKHEwBzjw+Vb2GlAKhS9oYf9w8KPHvwwPpAU=";
  useSourceTarget = true;
  classpath = [ "${asm_9_9_1}/asm-9.9.1.jar" ];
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
