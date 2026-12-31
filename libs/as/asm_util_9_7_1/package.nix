{
  asm_9_7_1,
  asm_tree_9_7_1,
  asm_analysis_9_7_1,
  asm_common,
}:
asm_common {
  artifactId = "asm-util";
  version = "9.7.1";
  srcHash = "sha256-1YBVZg6Z1rFdjSMwPoHN4yHP/wbxBTf5bb69yjS340I=";
  pomHash = "sha256-f7XmM2Ky1S133KO3VK661jV1HT/FIBkelQDs6eI0W3E=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_7_1}/asm-9.7.1.jar"
    "${asm_tree_9_7_1}/asm-tree-9.7.1.jar"
    "${asm_analysis_9_7_1}/asm-analysis-9.7.1.jar"
  ];
  testClass = "AsmUtilTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.objectweb.asm.util.Textifier;

    public class AsmUtilTest {
        @Test
        public void testTextifier() {
            assertNotNull(new Textifier());
        }
    }
  '';
}
