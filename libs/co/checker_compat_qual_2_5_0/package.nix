{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.checkerframework";
  artifactId = "checker-compat-qual";
  version = "2.5.0";
  srcHash = "sha256-WsxUV24rKRgm3dwNuEjOnJcCcXiiNayCYQEAOMRoFsk=";
  pomHash = "sha256-84aJSXOVno8s0Cuqh0L/KfFmzJvQviIoLM/nVq0i68I=";
  testClass = "CheckerCompatQualTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.checkerframework.checker.nullness.compatqual.NullableDecl;

    public class CheckerCompatQualTest {
        @NullableDecl
        static String value;

        @Test
        public void testNullableDeclAnnotation() throws Exception {
            NullableDecl annotation = CheckerCompatQualTest.class
                .getDeclaredField("value")
                .getAnnotation(NullableDecl.class);
            assertNotNull(annotation);
        }
    }
  '';
}
