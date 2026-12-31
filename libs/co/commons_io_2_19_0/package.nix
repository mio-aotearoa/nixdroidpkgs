{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "commons-io";
  artifactId = "commons-io";
  version = "2.19.0";
  srcHash = "sha256-fbmodkHCaybUXizZZwIgv0H3KRDBiHRQa7iwv3OAukU=";
  pomHash = "sha256-VCt6UC7WGVDRuDEStRsWF9NAfjpN9atWqY12Dg+MWVA=";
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
