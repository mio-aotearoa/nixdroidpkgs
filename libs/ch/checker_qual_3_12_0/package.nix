{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.checkerframework";
  artifactId = "checker-qual";
  version = "3.12.0";
  srcHash = "sha256-/ZmkUZXtiTgDYk0QMDhwVqlmAQE/XmHMq9eau03fqHY=";
  pomHash = "sha256-d1t6425iggs7htwao5rzfArEuF/0j3/khakionkPRrk=";
  testClass = "CheckerQualTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.checkerframework.checker.nullness.qual.Nullable;

    public class CheckerQualTest {
        @Test
        public void testNullableAnnotation() {
            assertNotNull(Nullable.class);
            assertEquals("org.checkerframework.checker.nullness.qual.Nullable", Nullable.class.getName());
        }
    }
  '';
}
