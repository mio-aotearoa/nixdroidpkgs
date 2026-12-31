{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.codehaus.mojo";
  artifactId = "animal-sniffer-annotations";
  version = "1.21";
  srcHash = "sha256-uWwOPpZobkrOkfQW/y98WlOlPyW+bkBPxxv88g6cJT4=";
  pomHash = "sha256-zercAJavswjtaEajO4OvpuvyvhurDmZyF2Nf5x8DJK8=";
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
