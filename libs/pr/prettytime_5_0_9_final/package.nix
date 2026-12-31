{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.ocpsoft.prettytime";
  artifactId = "prettytime";
  version = "5.0.9.Final";
  srcHash = "sha256-7A5MGjE+dscdBsBcCePuxLuiyNqMc+IR6Koq8Tencvw=";
  pomHash = "sha256-eelQuBPgloWGmAGcxHgcMnI9B1Vb3WHe9TbVB6wbxlQ=";
  testClass = "PrettyTimeTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.ocpsoft.prettytime.PrettyTime;

    public class PrettyTimeTest {
        @Test
        public void testFormat() {
            assertFalse(new PrettyTime().format(new java.util.Date(0)).isEmpty());
        }
    }
  '';
}
