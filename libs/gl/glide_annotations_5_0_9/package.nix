{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.github.bumptech.glide";
  artifactId = "annotations";
  version = "5.0.9";
  srcHash = "sha256-Xt2wcIH65eaqOzZcNll8bMhLgcaiDuZXgdapI5HknLk=";
  pomHash = "sha256-jmv2THqOrgYYCvPuwypT/M0XfO3D/SBqoCYYD2RaFrc=";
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
