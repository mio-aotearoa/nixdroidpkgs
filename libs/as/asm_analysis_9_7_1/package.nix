{
  asm_9_7_1,
  asm_tree_9_7_1,
  asm_common,
}:
asm_common {
  artifactId = "asm-analysis";
  version = "9.7.1";
  srcHash = "sha256-7g8zUC36vfzkvV5ErZHJuUeRZDO/SMKfQwNsnbnuNjk=";
  pomHash = "sha256-JcI3nyv8Kh5k5iw54rk8+w5IlweFKwjW/EcLHGpSue4=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_7_1}/asm-9.7.1.jar"
    "${asm_tree_9_7_1}/asm-tree-9.7.1.jar"
  ];
  testClass = "AsmAnalysisTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.objectweb.asm.tree.analysis.Analyzer;
    import org.objectweb.asm.tree.analysis.BasicInterpreter;

    public class AsmAnalysisTest {
        @Test
        public void testAnalyzer() {
            Analyzer<?> analyzer = new Analyzer<>(new BasicInterpreter());
            assertNotNull(analyzer);
        }
    }
  '';
}
