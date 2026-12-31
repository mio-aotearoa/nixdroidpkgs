{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "commons-io";
  artifactId = "commons-io";
  version = "2.4";
  srcHash = "sha256-1GNbNIu78/Fm2XKwUrxMrFsybBM77te4ocq36iK2HgE=";
  pomHash = "sha256-srXdRs+Zj6Ym62+KHBFPYWfI05JpQWTmJTPliY6bMfI=";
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
