{
  asm_9_8,
  asm_common,
}:
asm_common {
  artifactId = "asm-tree";
  version = "9.8";
  srcHash = "sha256-RC0yvmEGpBthwu3wX4rklsTFTMpuc9nVnTjpy1SCDEQ=";
  pomHash = "sha256-cUnn+qDhkSlvh5ru2SCciULTmPBpjSzKGpxijy4qj3c=";
  useSourceTarget = true;
  classpath = [ "${asm_9_8}/asm-9.8.jar" ];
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
