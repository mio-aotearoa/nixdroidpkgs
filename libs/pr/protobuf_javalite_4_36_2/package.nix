{
  jdk8_headless,
  maven_source_jar_common,
}:
maven_source_jar_common {
  groupId = "com.google.protobuf";
  artifactId = "protobuf-javalite";
  version = "4.36.2";
  srcHash = "sha256-tgF4/36Imd8AG1IHA9RvYtEK733vH9LANUmml4Hxfv8=";
  pomHash = "sha256-yEU45IVihJ7jrV318AtF7He8fAUS9sv7QiNIkDKfT0g=";
  sourceRoot = "com/google/protobuf";
  jdk = jdk8_headless;
  useSourceTarget = true;
  testClass = "ProtobufJavaliteTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.protobuf.ByteString;

    public class ProtobufJavaliteTest {
        @Test
        public void testByteString() {
            ByteString value = ByteString.copyFromUtf8("hello");
            assertEquals(5, value.size());
            assertEquals("hello", value.toStringUtf8());
        }
    }
  '';
}
