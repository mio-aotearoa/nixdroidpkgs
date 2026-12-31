{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.codehaus.plexus";
  artifactId = "plexus-utils";
  version = "3.6.1";
  srcHash = "sha256-+bDapNNyis9iqQ8HE2tWeQtnfdQmRNFphVufnsQQon0=";
  pomHash = "sha256-yDlzc3ga9kCnbF2ojxZ0KTtPyaI5HQdo7j/HkYg7BA0=";
  testClass = "PlexusUtilsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.codehaus.plexus.util.StringUtils;

    public class PlexusUtilsTest {
        @Test
        public void testTrim() {
                        assertEquals("hi", StringUtils.trim("  hi  "));
        }
    }
  '';
}
