{
  asm_9_8,
  asm_tree_9_8,
  asm_analysis_9_8,
  asm_common,
}:
asm_common {
  artifactId = "asm-util";
  version = "9.8";
  srcHash = "sha256-2O56a9BmJV4Rh8PWTq1oLWB8SUdYjmtyfDWncaevrJM=";
  pomHash = "sha256-JNCXDhceKRe4Oo8PBdUKHNtcguUIVVtS28ydM2HE8Ow=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_8}/asm-9.8.jar"
    "${asm_tree_9_8}/asm-tree-9.8.jar"
    "${asm_analysis_9_8}/asm-analysis-9.8.jar"
  ];
  testClass = "AsmUtilTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.objectweb.asm.util.Textifier;
    import org.objectweb.asm.util.TraceClassVisitor;
    import org.objectweb.asm.ClassWriter;

    public class AsmUtilTest {
        @Test
        public void testTraceVisitor() {
            ClassWriter writer = new ClassWriter(0);
            TraceClassVisitor visitor = new TraceClassVisitor(writer, new Textifier(), new java.io.PrintWriter(new java.io.StringWriter()));
            assertNotNull(visitor);
        }
    }
  '';
}
