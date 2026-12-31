{
  jdk8_headless,
  maven_source_jar_common,
}:
maven_source_jar_common {
  groupId = "com.google.protobuf";
  artifactId = "protobuf-javalite";
  version = "4.26.1";
  srcHash = "sha256-Oiay0LbiUT//FY1Ki3jph2sW+r2Fu8rRNUdymcT2aM8=";
  pomHash = "sha256-CHhKCxE8N0vBBaNDQOXe+C835lk9VuRJ/LUuHhnal58=";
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
