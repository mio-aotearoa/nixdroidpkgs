{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.github.bumptech.glide";
  artifactId = "annotations";
  version = "5.0.7";
  srcHash = "sha256-wNrAYJZRM4QFsVZaz+LvWELSLUv1MXppIr8xom8dXiw=";
  pomHash = "sha256-TinX6ki3oDZLxY5e0fiIk6KcDA0NCCKLxlpAc0cyHdY=";
  testClass = "GlideAnnotationsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.bumptech.glide.annotation.GlideModule;

    public class GlideAnnotationsTest {
        @Test
        public void testGlideModuleRetention() {
            java.lang.annotation.Retention retention = GlideModule.class
                .getAnnotation(java.lang.annotation.Retention.class);
            assertNotNull(retention);
            assertEquals(java.lang.annotation.RetentionPolicy.CLASS, retention.value());
        }
    }
  '';
}
