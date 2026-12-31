{
  maven_source_jar_common,
  jdk8_headless,
  error_prone_annotations_2_47_0,
  j2objc_annotations_3_1,
  jsr305_3_0_2,
  checker_qual_3_49_5,
  animal_sniffer_annotations_1_24,
  failureaccess_1_0_3,
}:
let
  classpath = [
    "${error_prone_annotations_2_47_0}/error_prone_annotations-2.47.0.jar"
    "${j2objc_annotations_3_1}/j2objc-annotations-3.1.jar"
    "${jsr305_3_0_2}/jsr305-3.0.2.jar"
    "${checker_qual_3_49_5}/checker-qual-3.49.5.jar"
    "${animal_sniffer_annotations_1_24}/animal-sniffer-annotations-1.24.jar"
    "${failureaccess_1_0_3}/failureaccess-1.0.3.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.google.guava";
  artifactId = "guava";
  version = "32.0.1-android";
  srcHash = "sha256-Ah2c9NsXsxMpSaSN2Qx4PMpJWZhj665knVukoKhmKVQ=";
  jdk = jdk8_headless;
  useSourceTarget = true;
  pomHash = "sha256-zybOY0YftYXK0l3GkydliDEiZDw77sXjJp9mfHMpWsQ=";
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
