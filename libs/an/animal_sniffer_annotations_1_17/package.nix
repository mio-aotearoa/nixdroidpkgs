{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.codehaus.mojo";
  artifactId = "animal-sniffer-annotations";
  version = "1.17";
  srcHash = "sha256-JXFHSmdvd1qM3RX7mx2iDEwSHtf0Kl2T/KDntuIBW0A=";
  pomHash = "sha256-6VarXS60j6uuEjANDNLTKU1KKkGrwgaMI8tNYK12y+U=";
  testClass = "AnimalSnifferAnnotationsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.codehaus.mojo.animal_sniffer.IgnoreJRERequirement;

    public class AnimalSnifferAnnotationsTest {
        @Test
        public void testAnnotationClass() {
            assertNotNull(IgnoreJRERequirement.class);
        }
    }
  '';
}
