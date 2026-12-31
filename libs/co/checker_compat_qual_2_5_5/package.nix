{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.checkerframework";
  artifactId = "checker-compat-qual";
  version = "2.5.5";
  srcHash = "sha256-fGOkpGsu+QP5Qa6sY9qH3TRb4yQ7RyeWqpRfpxW/PKk=";
  pomHash = "sha256-QvIevZGDvgSe5a/IIrNFQDpdp2QDeHVzSgObDW4DU74=";
  testClass = "CheckerCompatQualTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.checkerframework.checker.nullness.compatqual.NullableDecl;

    public class CheckerCompatQualTest {
        @Test
        public void testNullableDeclAnnotation() {
                        assertNotNull(NullableDecl.class);
        }
    }
  '';
}
