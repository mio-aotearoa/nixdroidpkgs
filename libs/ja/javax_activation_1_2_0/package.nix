{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.sun.activation";
  artifactId = "javax.activation";
  version = "1.2.0";
  srcHash = "sha256-flrtDMNUaE8clqHSRRPJXwlxVBue0Dv5CngroYlXECI=";
  pomHash = "sha256-+Hm26UWFTGkAsNvuHIOE16s95+FX/XrISTdAXEFtKl4=";
  testClass = "JavaxActivationTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import javax.activation.MimeType;

    public class JavaxActivationTest {
        @Test
        public void testMimeType() throws Exception {
            MimeType mimeType = new MimeType("text/plain; charset=UTF-8");
            assertEquals("text", mimeType.getPrimaryType());
            assertEquals("plain", mimeType.getSubType());
            assertEquals("UTF-8", mimeType.getParameter("charset"));
        }
    }
  '';
}
