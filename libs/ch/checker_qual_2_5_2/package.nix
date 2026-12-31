{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.checkerframework";
  artifactId = "checker-qual";
  version = "2.5.2";
  srcHash = "sha256-ghxcY6bxVqO7SYxbu2E1gNnY9BNBMaVifTMPxAGGadI=";
  pomHash = "sha256-3EzUOKNkYtATwjOMjiBtECoyKgDzNynolV7iGYWcnt4=";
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
