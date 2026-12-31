{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.errorprone";
  artifactId = "error_prone_annotations";
  version = "2.2.0";
  srcHash = "sha256-YmrczUiUvucsP5oDhIEiQNzBKC+zeoej9suUkkoIlJY=";
  pomHash = "sha256-XgJY6huk5RoTN0JoC8IkSPerIUvkBz6GGfZF7xvkLdU=";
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
