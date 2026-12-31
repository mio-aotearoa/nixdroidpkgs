{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.intellij";
  artifactId = "annotations";
  version = "12.0";
  srcHash = "sha256-yw5rlne8xr6fdwZlo/BJv/a8BkIusWl65IXNyqAt81I=";
  pomHash = "sha256-+vgt4NwC4MCuMnzWU/NyVUlrLlP84oCzq0yzRVOokIY=";
  testClass = "IntellijAnnotationsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.intellij.lang.annotations.JdkConstants;

    public class IntellijAnnotationsTest {
        @Test
        public void testJdkConstantsAnnotations() {
            assertTrue(JdkConstants.FontStyle.class.isAnnotation());
            assertTrue(JdkConstants.CalendarMonth.class.isAnnotation());
        }
    }
  '';
}
