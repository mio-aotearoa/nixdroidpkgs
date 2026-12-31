{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.auto.service";
  artifactId = "auto-service-annotations";
  version = "1.1.1";
  srcHash = "sha256-NxvAbYYSePgEgVe1Fy/V6DBBDN2c3fHMoCzZ6te2T/8=";
  pomHash = "sha256-Fln9CiXOqfqav7GN6517GAzOOs6rFv+eYlRhVn5Eot8=";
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
