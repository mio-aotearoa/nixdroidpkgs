{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.protobuf";
  artifactId = "protobuf-java";
  version = "4.28.2";
  srcHash = "sha256-szm8wbQktwjUDBHTn9qF8A+cS4CwBVs7LE28cZ9nDAc=";
  pomHash = "sha256-Hq7M4j+0exrlSZbxbA1UhVY6ly7CYreKgYDgfwqnclM=";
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
