{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.protobuf";
  artifactId = "protobuf-java";
  version = "3.24.4";
  srcHash = "sha256-dJnQVQGvIGdcCHXloddX+q5VFQE5lbcPBW+GTOiRj0k=";
  pomHash = "sha256-OUEiHKZXgZ3evZX+i3QPRwr3q/MEYLE+ocmrefEPq5E=";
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
