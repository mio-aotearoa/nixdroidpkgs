{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.checkerframework";
  artifactId = "checker-qual";
  version = "3.13.0";
  srcHash = "sha256-Uv1bkI7TiyxUP6w3HCGS/yiW/sDz3eop8jtdsRen6m4=";
  pomHash = "sha256-MP1ufws15rlGUZmlsdYhcrL7DIk51M3pRFFsT5M0K4s=";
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
