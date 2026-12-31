{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.checkerframework";
  artifactId = "checker-qual";
  version = "2.5.5";
  srcHash = "sha256-I2ywLurLbBHHRX/kOdxJrEo9X6HYyJE57qhcapQjbd4=";
  pomHash = "sha256-rTtuZNqCPiJcabHJg9CXKIVyL0mvJ0P/wRb7NiJDWNo=";
  testClass = "CheckerQualTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.checkerframework.checker.nullness.qual.Nullable;

    public class CheckerQualTest {
        @Test
        public void testNullableAnnotation() {
                        assertNotNull(Nullable.class);
        }
    }
  '';
}
