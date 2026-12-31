{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "commons-codec";
  artifactId = "commons-codec";
  version = "1.3";
  srcHash = "sha256-kvDlw1etbr+bq2+ie8T3fjqFFjdvlxSpkoC2Xb/mWMo=";
  pomHash = "sha256-0VfjQkTohN2R+gGSHKhDcuEfe7CP7bXUVsBnDCgFRjY=";
  testClass = "CommonsCodecTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.apache.commons.codec.binary.Hex;

    public class CommonsCodecTest {
        @Test
        public void testHexEncode() {
            assertEquals("6869", new String(Hex.encodeHex("hi".getBytes())));
        }
    }
  '';
}
