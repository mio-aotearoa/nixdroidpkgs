{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.jetbrains";
  artifactId = "annotations";
  version = "20.1.0";
  srcHash = "sha256-1VvI8sCmYXPxDmkjCvuNomUE22be1nwKgWtZD6z85No=";
  pomHash = "sha256-RKoM0kV47KB8dgMdQsQv+8rmHOwxMFdeIxlparBUgQQ=";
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
