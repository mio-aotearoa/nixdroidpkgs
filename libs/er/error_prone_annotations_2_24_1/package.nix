{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.errorprone";
  artifactId = "error_prone_annotations";
  version = "2.24.1";
  srcHash = "sha256-0NY7UHuSs2042Tjpba8mC6pV5zn+ng1kJRm4+sgj0og=";
  pomHash = "sha256-dW0LPDkGWZ2XMUDuziZuDej08ZKvFLGQBq8Un+kO+NU=";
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
