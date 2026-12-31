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
  version = "1.2.1";
  srcHash = "sha256-aAL8bkj4TKytq5QYvI66cy9MakGJ/IVpsfYZy4gRKyU=";
  pomHash = "sha256-E7S1AGKUn4sTQ5J8WBU207sFG4r+pQmqb5AvTeKLwbI=";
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
