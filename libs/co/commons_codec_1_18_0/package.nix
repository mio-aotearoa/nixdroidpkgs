{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "commons-codec";
  artifactId = "commons-codec";
  version = "1.18.0";
  srcHash = "sha256-bFDj3YEoQTm63flLPQ940lE17qCFP2SVJnGWzc9ZSeM=";
  pomHash = "sha256-dLkW2ksDhMYZ5t1MGN7+iqQ4f3lSBSU8+0u7L0WM3c4=";
  testClass = "CommonsCodecTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.apache.commons.codec.binary.Hex;

    public class CommonsCodecTest {
        @Test
        public void testHexEncode() {
            assertEquals("6869", Hex.encodeHexString("hi".getBytes()));
        }
    }
  '';
}
