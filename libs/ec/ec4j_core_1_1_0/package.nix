{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.ec4j.core";
  artifactId = "ec4j-core";
  version = "1.1.0";
  srcHash = "sha256-mfVGwWaGMHUfByVDLHFKhVvQS9tZk6by/e8hCe87ehs=";
  pomHash = "sha256-QMd1ZnphclrgaTTj+MENFtH20P6S7Ft0Hjmy/AlITiA=";
  testClass = "Ec4jCoreTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.ec4j.core.EditorConfigLoader;

    public class Ec4jCoreTest {
        @Test
        public void testEditorConfigLoader() {
            assertNotNull(EditorConfigLoader.class);
        }
    }
  '';
}
