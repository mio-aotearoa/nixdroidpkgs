{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.protobuf";
  artifactId = "protobuf-java";
  version = "4.28.3";
  srcHash = "sha256-02imhKL9cMSC3H+EIJmpObVi7/7uRcmlYtuoaC9xM7w=";
  pomHash = "sha256-9wvqdL0LUyXC0vxNWNhhY3RAGXONHKQ24GfXM8X3wSU=";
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
