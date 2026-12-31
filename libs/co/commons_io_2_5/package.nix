{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "commons-io";
  artifactId = "commons-io";
  version = "2.5";
  srcHash = "sha256-O2m1GNmoRHMuNVCbeeSZ/KY6lg7kMBscltwy6H8/YKE=";
  pomHash = "sha256-KOuymYvH16yyUHhSaXFkCJIADzQTWG/0LWEfEEO/7DA=";
  testClass = "CommonsIoTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.apache.commons.io.FilenameUtils;

    public class CommonsIoTest {
        @Test
        public void testGetExtension() {
            assertEquals("txt", FilenameUtils.getExtension("file.txt"));
        }
    }
  '';
}
