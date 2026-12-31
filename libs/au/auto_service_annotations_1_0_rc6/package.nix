{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.auto.service";
  artifactId = "auto-service-annotations";
  version = "1.0-rc6";
  srcHash = "sha256-g+8Juj3+wBxBIuI/zdoSrm7OSWlY76iZDqf1hf9Zv00=";
  pomHash = "sha256-4v5pv8lOgNeYQpm749sPWpx2eZwsPbC454MCItRYCAI=";
  testClass = "AutoServiceAnnotationsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.auto.service.AutoService;

    public class AutoServiceAnnotationsTest {
        @Test
        public void testAnnotationPresent() {
                        assertNotNull(AutoService.class);
        }
    }
  '';
}
