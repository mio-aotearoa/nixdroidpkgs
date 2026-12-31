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
  version = "2.17.0";
  srcHash = "sha256-ytqqcjLhRpq/UVuZ8mQrEg/tn2jW82iZ7kkwWLIVnxg=";
  pomHash = "sha256-PwKBU6WFxZ9Viz5Dp8mAmmAai7XpEGHWxlj/+iTLjiY=";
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
