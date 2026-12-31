{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.nanohttpd";
  artifactId = "nanohttpd";
  version = "2.3.1";
  srcHash = "sha256-cbV7MJ3RnKe/zrOw+peskEirLLkComBzc2MxUPGZemc=";
  pomHash = "sha256-VndpyOhG+pjSTmVqxU8qmSIm+iEIaXnym26kTNuNkeM=";
  testClass = "NanoHttpdTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import fi.iki.elonen.NanoHTTPD;

    public class NanoHttpdTest {
        @Test
        public void testStatusLookup() {
            assertEquals("200 OK", NanoHTTPD.Response.Status.OK.getDescription());
            assertEquals(NanoHTTPD.Response.Status.NOT_FOUND, NanoHTTPD.Response.Status.lookup(404));
        }
    }
  '';
}
