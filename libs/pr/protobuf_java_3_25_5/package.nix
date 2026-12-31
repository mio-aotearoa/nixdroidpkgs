{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.protobuf";
  artifactId = "protobuf-java";
  version = "3.25.5";
  srcHash = "sha256-1oboAjKeQpVOcumzsUi2futPbz7TJ6vEUIt5/aSTfDs=";
  pomHash = "sha256-51IDIVeno5vpvjeGaEB1RSpGzVhrKGWr0z5wdWikyK8=";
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
