{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "net.ltgt.gradle.incap";
  artifactId = "incap";
  version = "0.2";
  srcHash = "sha256-FcPNITohTJTvftJi4AqxDHXRaAsLkgO0eAHnBo3hz1w=";
  pomHash = "sha256-GkoIoeiNMgUs2C3C90CzTTBI4sDmp8K/4jCe0Adx9zo=";
  testClass = "IncapTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import net.ltgt.gradle.incap.IncrementalAnnotationProcessor;

    public class IncapTest {
        @Test
        public void testAnnotationPresent() {
                        assertTrue(IncrementalAnnotationProcessor.class.isAnnotation());
        }
    }
  '';
}
