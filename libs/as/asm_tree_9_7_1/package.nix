{
  asm_9_7_1,
  asm_common,
}:
asm_common {
  artifactId = "asm-tree";
  version = "9.7.1";
  srcHash = "sha256-RC0yvmEGpBthwu3wX4rklsTFTMpuc9nVnTjpy1SCDEQ=";
  pomHash = "sha256-E7kF9l5/1DynZ09Azao3Z5ukhYxsnZ+48Xp6/ZuqvJ4=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_7_1}/asm-9.7.1.jar"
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
