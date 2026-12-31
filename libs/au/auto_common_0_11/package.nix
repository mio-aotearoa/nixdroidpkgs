{
  maven_source_jar_common,
  guava_33_4_0_jre,
  javapoet_1_13_0,
  checker_qual_3_49_5,
}:
let
  classpath = [
    "${guava_33_4_0_jre}/guava-33.4.0-jre.jar"
    "${javapoet_1_13_0}/javapoet-1.13.0.jar"
    "${checker_qual_3_49_5}/checker-qual-3.49.5.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.google.auto";
  artifactId = "auto-common";
  version = "0.11";
  srcHash = "sha256-5ECiVKyZ8QswFVORh9W2qEDP3c/Mv29CMoyhMxTaD5w=";
  pomHash = "sha256-3uZ78wnaHgokFDDeJrt+di7/kN4IJv8ccF2III9eGQM=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "AutoCommonTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.auto.common.MoreTypes;

    public class AutoCommonTest {
        @Test
        public void testClassExists() {
            assertNotNull(MoreTypes.class);
        }
    }
  '';
}
