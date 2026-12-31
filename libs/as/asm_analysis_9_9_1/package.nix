{
  asm_9_9_1,
  asm_tree_9_9_1,
  asm_common,
}:
asm_common {
  artifactId = "asm-analysis";
  version = "9.9.1";
  srcHash = "sha256-/3MdQB6iQHdZ6hm0sCWADTJJWlGpEvJVPZh83dpCR3M=";
  pomHash = "sha256-NiF+gtimATTPIQ+A63bdrllVkcYIXKuBa1qhDOmfy6A=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_9_1}/asm-9.9.1.jar"
    "${asm_tree_9_9_1}/asm-tree-9.9.1.jar"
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
