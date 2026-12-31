{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.errorprone";
  artifactId = "error_prone_annotations";
  version = "2.50.0";
  srcHash = "sha256-9/W4cNXxi83NnY3ETWrjWTzCmdMviIrrKf7+h2YUc9c=";
  pomHash = "sha256-caBoDSdzJLq0a+xLAPbxEcG3lKkx0NjNp5vLkkaYL5I=";
  testClass = "ErrorProneAnnotationsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.errorprone.annotations.CanIgnoreReturnValue;

    public class ErrorProneAnnotationsTest {
        @Test
        public void testRetention() {
            java.lang.annotation.Retention retention = CanIgnoreReturnValue.class
                .getAnnotation(java.lang.annotation.Retention.class);
            assertNotNull(retention);
            assertEquals(java.lang.annotation.RetentionPolicy.CLASS, retention.value());
        }
    }
  '';
}
