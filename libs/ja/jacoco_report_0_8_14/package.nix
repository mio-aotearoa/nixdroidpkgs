{
  maven_source_jar_common,
  jacoco_core_0_8_14,
  asm_9_8,
}:
let
  classpath = [
    "${jacoco_core_0_8_14}/org.jacoco.core-0.8.14.jar"
    "${asm_9_8}/asm-9.8.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.jacoco";
  artifactId = "org.jacoco.report";
  version = "0.8.14";
  srcHash = "sha256-gKwvrCEtakWDt/Al3HtgLzhKnfzbzNDpy3jEFen1/8Y=";
  pomHash = "sha256-4uvyxYD4avp/dfQ6KBCd2JTEJGOSi8mRF3fjUnUQjlg=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "JacocoReportTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.jacoco.report.FileMultiReportOutput;

    public class JacocoReportTest {
        @Test
        public void testReportOutputClass() {
            assertNotNull(FileMultiReportOutput.class);
        }
    }
  '';
}
