{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.auto.service";
  artifactId = "auto-service-annotations";
  version = "1.0";
  srcHash = "sha256-oGP0lciqp2NyZSmiQcoVEKb/PZyS9RHf/RMcQwPK7UQ=";
  pomHash = "sha256-l5e3cfWRBrmrh6jN2YoUIXOtjkeQ/F5r/HkxbYcyxwE=";
  testClass = "AutoServiceAnnotationsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.auto.service.AutoService;

    public class AutoServiceAnnotationsTest {
        @Test
        public void testAnnotationClass() {
            assertNotNull(AutoService.class);
        }
    }
  '';
}
