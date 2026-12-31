{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.protobuf";
  artifactId = "protobuf-java";
  version = "4.34.0";
  srcHash = "sha256-H8QVCjpQPOOEuULliaLSNxDVAB0lc8on4ahECDl8GbI=";
  pomHash = "sha256-7hJ+jHz+P5QTzog5pgq4mM1fo6vCoGlD2nA0nL+IfI0=";
  useSourceTarget = true;
  testClass = "ProtobufJavaTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.protobuf.ByteString;

    public class ProtobufJavaTest {
        @Test
        public void testByteStringRoundTrip() {
            ByteString value = ByteString.copyFromUtf8("hello protobuf");
            assertEquals("hello protobuf", value.toStringUtf8());
            assertEquals(14, value.size());
        }
    }
  '';
}
