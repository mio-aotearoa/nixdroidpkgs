{
  maven_source_jar_common,
  protobuf_java_3_25_5,
}:
let
  classpath = [ "${protobuf_java_3_25_5}/protobuf-java-3.25.5.jar" ];
in
maven_source_jar_common {
  groupId = "com.google.api.grpc";
  artifactId = "proto-google-common-protos";
  version = "2.48.0";
  srcHash = "sha256-aVTuIFfiAe2pWE7cu554FknhWoCK2u+HlC8fU5ovZVE=";
  pomHash = "sha256-ReuSeyJoX8Eb+rac5q07Q59y2Bajp95GvSP07Rm/icM=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "ProtoGoogleCommonProtosTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.type.Date;

    public class ProtoGoogleCommonProtosTest {
        @Test
        public void testDateMessage() {
            Date date = Date.newBuilder().setYear(2024).setMonth(2).setDay(29).build();
            assertEquals(2024, date.getYear());
            assertEquals(2, date.getMonth());
            assertEquals(29, date.getDay());
        }
    }
  '';
}
