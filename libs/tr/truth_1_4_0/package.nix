{
  maven_source_jar_common,
  guava_33_4_0_jre,
  checker_qual_3_19_0,
  junit_4,
  java-hamcrest,
  j2objc_annotations_3_1,
  auto_value_annotations_1_6_3,
  error_prone_annotations_2_47_0,
  asm_9_8,
}:
let
  classpath = [
    "${guava_33_4_0_jre}/guava-33.4.0-jre.jar"
    "${checker_qual_3_19_0}/checker-qual-3.19.0.jar"
    "${junit_4}/share/java/junit.jar"
    "${java-hamcrest}/share/java/hamcrest-3.0.jar"
    "${j2objc_annotations_3_1}/j2objc-annotations-3.1.jar"
    "${auto_value_annotations_1_6_3}/auto-value-annotations-1.6.3.jar"
    "${error_prone_annotations_2_47_0}/error_prone_annotations-2.47.0.jar"
    "${asm_9_8}/asm-9.8.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.google.truth";
  artifactId = "truth";
  version = "1.4.0";
  srcHash = "sha256-8oNOer3Qj1qzHe/kCfYB4IY7MfP0cQWrPFro30pocxg=";
  pomHash = "sha256-v4+lYqfRXWNEU9f/LidC/eACm2VNhwtK0uejf89mTnY=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "TruthTest";
  testSource = ''
    import org.junit.Test;
    import static com.google.common.truth.Truth.assertThat;

    public class TruthTest {
        @Test
        public void testAssertThat() {
            assertThat("value").isEqualTo("value");
        }
    }
  '';
}
