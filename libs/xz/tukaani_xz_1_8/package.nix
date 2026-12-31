{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.tukaani";
  artifactId = "xz";
  version = "1.8";
  srcHash = "sha256-kCxz3NQ0Fws4z8wVLyVjc58+IchvyH6PQ6UvCLqdYSA=";
  pomHash = "sha256-8p51y4jrSsv35apcCe1V6sLLrmAdY6nzdSMfRUUsEBM=";
  testClass = "XzTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import java.io.ByteArrayInputStream;
    import java.io.ByteArrayOutputStream;
    import org.tukaani.xz.LZMA2Options;
    import org.tukaani.xz.XZInputStream;
    import org.tukaani.xz.XZOutputStream;

    public class XzTest {
        @Test
        public void testRoundTrip() throws Exception {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            try (XZOutputStream xz = new XZOutputStream(out, new LZMA2Options())) {
                xz.write("hello".getBytes("UTF-8"));
            }
            try (XZInputStream in = new XZInputStream(new ByteArrayInputStream(out.toByteArray()))) {
                assertEquals('h', in.read());
            }
        }
    }
  '';
}
