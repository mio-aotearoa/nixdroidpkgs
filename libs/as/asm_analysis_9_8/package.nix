{
  asm_9_8,
  asm_tree_9_8,
  asm_common,
}:
asm_common {
  artifactId = "asm-analysis";
  version = "9.8";
  srcHash = "sha256-/3MdQB6iQHdZ6hm0sCWADTJJWlGpEvJVPZh83dpCR3M=";
  pomHash = "sha256-xXR+JccuGwfVJjx1x4rWGmJt0kWPr8r8I/gdMlPuQu0=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_8}/asm-9.8.jar"
    "${asm_tree_9_8}/asm-tree-9.8.jar"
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
