{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "commons-codec";
  artifactId = "commons-codec";
  version = "1.9";
  srcHash = "sha256-m2dVAvc6enjEulQ6aKRIZJh1ID1b4igclOsx2+5Cbyw=";
  pomHash = "sha256-5e/PA5zZCWiMIB3FR5sUT9bwHw5AJSt/xefS4bXAeZA=";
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
