{
  maven_source_jar_common,
  auto_common_1_2_1,
  auto_service_annotations_1_1_1,
  guava_33_4_0_jre,
}:
let
  classpath = [
    "${auto_common_1_2_1}/auto-common-1.2.1.jar"
    "${auto_service_annotations_1_1_1}/auto-service-annotations-1.1.1.jar"
    "${guava_33_4_0_jre}/guava-33.4.0-jre.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.google.auto.service";
  artifactId = "auto-service";
  version = "1.1.1";
  srcHash = "sha256-aWWkdhU49Ac77+KWfhHn9vLOZ0pcUn3jyR47qI7AdDI=";
  pomHash = "sha256-DFPC+HlJs76PHIxnu3bAjtT0vrjbqkdcMrpZPUYXYxc=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "AutoServiceTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.auto.service.processor.AutoServiceProcessor;

    public class AutoServiceTest {
        @Test
        public void testProcessorExists() {
            assertNotNull(AutoServiceProcessor.class);
        }
    }
  '';
}
