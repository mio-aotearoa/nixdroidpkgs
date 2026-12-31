{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.jetbrains";
  artifactId = "annotations";
  version = "26.1.0";
  srcHash = "sha256-c21+DkvZVXDsiFbKz/o8NOt4rY5FynjF32ENc0eWO1M=";
  pomHash = "sha256-+NxQzzqsS87HQKkJVfKADkElHpxANjC3W3UtO271vuI=";
  testClass = "AnnotationsTest";
  testSource = ''

    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.jetbrains.annotations.NotNull;
    import org.jetbrains.annotations.Nullable;

    public class AnnotationsTest {
        @Test
        public void testAnnotationsExist() {
            assertNotNull(NotNull.class);
            assertNotNull(Nullable.class);
        }
    }
  '';
}
