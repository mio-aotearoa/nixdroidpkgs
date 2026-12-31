{
  error_prone_annotations_2_18_0,
  gson_2_8_9,
  guava_32_0_1_jre,
  j2objc_annotations_2_8,
  jsr305_3_0_2,
  maven_source_jar_common,
  protobuf_java_3_24_4,
}:
let
  classpath = [
    "${protobuf_java_3_24_4}/protobuf-java-3.24.4.jar"
    "${jsr305_3_0_2}/jsr305-3.0.2.jar"
    "${gson_2_8_9}/gson-2.8.9.jar"
    "${error_prone_annotations_2_18_0}/error_prone_annotations-2.18.0.jar"
    "${guava_32_0_1_jre}/guava-32.0.1-jre.jar"
    "${j2objc_annotations_2_8}/j2objc-annotations-2.8.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.google.protobuf";
  artifactId = "protobuf-java-util";
  version = "3.24.4";
  srcHash = "sha256-0ONIVwzVB6SgXcYUhGaG9VCl0OB8OchqNJv0+E5slVY=";
  pomHash = "sha256-nwzsJ21NnVpD1uKcwrAk5GgEyThqlvpSfu/Xv3SI5/A=";
  sourceRoot = "com/google/protobuf/util";
  inherit classpath;
  testClasspath = classpath;
  testClass = "ProtobufJavaUtilTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.protobuf.util.Timestamps;

    public class ProtobufJavaUtilTest {
        @Test
        public void testTimestampFormat() {
            assertEquals("1970-01-01T00:00:00Z", Timestamps.toString(Timestamps.fromMillis(0)));
        }
    }
  '';
}
