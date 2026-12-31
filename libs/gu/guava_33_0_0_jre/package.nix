{
  maven_source_jar_common,
  jdk8_headless,
  error_prone_annotations_2_23_0,
  j2objc_annotations_2_8,
  jsr305_3_0_2,
  checker_qual_3_49_5,
  animal_sniffer_annotations_1_23,
  failureaccess_1_0_2,
}:
let
  classpath = [
    "${error_prone_annotations_2_23_0}/error_prone_annotations-2.23.0.jar"
    "${j2objc_annotations_2_8}/j2objc-annotations-2.8.jar"
    "${jsr305_3_0_2}/jsr305-3.0.2.jar"
    "${checker_qual_3_49_5}/checker-qual-3.49.5.jar"
    "${animal_sniffer_annotations_1_23}/animal-sniffer-annotations-1.23.jar"
    "${failureaccess_1_0_2}/failureaccess-1.0.2.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.google.guava";
  artifactId = "guava";
  version = "33.0.0-jre";
  srcHash = "sha256-DBfZEXheimBtCRqmdA1tUg8wd0nCvd9uNQZtUv4ANuU=";
  jdk = jdk8_headless;
  useSourceTarget = true;
  pomHash = "sha256-/XCxTEQZhsIubSLO0ldnh3Vr5JGLFFqKvSI+OoC24y0=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "GuavaTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.common.collect.ImmutableList;

    public class GuavaTest {
        @Test
        public void testImmutableList() {
            ImmutableList<String> list = ImmutableList.of("a", "b", "c");
            assertEquals(3, list.size());
            assertEquals("b", list.get(1));
        }
    }
  '';
}
