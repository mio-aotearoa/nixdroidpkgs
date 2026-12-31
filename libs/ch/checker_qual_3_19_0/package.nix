{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.checkerframework";
  artifactId = "checker-qual";
  version = "3.19.0";
  srcHash = "sha256-HyJuKQEWJHXKoBUVMElt0BBwGr1BSX689qd7VXvcNjs=";
  pomHash = "sha256-KbqcXOGpS3AL2CPE7WEvWCe1kPGaSXdf1+uPmX+Ko3E=";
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
