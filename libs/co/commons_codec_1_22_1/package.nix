{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "commons-codec";
  artifactId = "commons-codec";
  version = "1.22.1";
  srcHash = "sha256-lkRO4vpaQdxNO3uV9GtnSVeV1FjiBQ/Ai7iKt/h6wCE=";
  pomHash = "sha256-TPxaogES0THGlJ+Aux6K3OOf/qmlqTW0yaN7fJqrHJE=";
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
