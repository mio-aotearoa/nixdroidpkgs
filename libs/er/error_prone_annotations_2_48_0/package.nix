{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.errorprone";
  artifactId = "error_prone_annotations";
  version = "2.48.0";
  srcHash = "sha256-XBx7eXqh7/oFCgbS2YU0oodQ9fqLzKVtj0moZsqL0D8=";
  pomHash = "sha256-GJ4JrQSJwyXpDaqp1cj0BjMGAvo2Zgm8oHy82tA6udo=";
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
