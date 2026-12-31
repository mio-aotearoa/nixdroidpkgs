{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "commons-codec";
  artifactId = "commons-codec";
  version = "1.22.0";
  srcHash = "sha256-IXFGt6PKuYobyms/Cq1drhNrY6NsEpvMsH3ftp/tNWE=";
  pomHash = "sha256-2aVl2Xj6pp0rEZX7HsJ+YPKef+sJr7ha2sePKABo+P4=";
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
