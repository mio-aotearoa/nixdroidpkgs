{
  maven_source_jar_common,
  jacoco_core_0_8_13,
  asm_9_7_1,
}:
let
  classpath = [
    "${jacoco_core_0_8_13}/org.jacoco.core-0.8.13.jar"
    "${asm_9_7_1}/asm-9.7.1.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.jacoco";
  artifactId = "org.jacoco.report";
  version = "0.8.13";
  srcHash = "sha256-0yYjd5IQnICVpk+WV4xrdFfiCCcS99KTpB1uGaccC+U=";
  pomHash = "sha256-EBBlOpAAx+qoVqJx+E0HH/Rt6nojdbhKitmiOz5lPOg=";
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
