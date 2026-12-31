{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.checkerframework";
  artifactId = "checker-compat-qual";
  version = "2.5.3";
  srcHash = "sha256-aAEXc/1gz8d3JQgTQIZ4chC6KhRD4/nD9dQjOiJsM0Y=";
  pomHash = "sha256-9/zayZ6zPRafbVKjVUHCL/0U9FirvPVvnEnuFIZZjJw=";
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
