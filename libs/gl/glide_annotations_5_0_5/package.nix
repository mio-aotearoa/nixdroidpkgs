{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.github.bumptech.glide";
  artifactId = "annotations";
  version = "5.0.5";
  srcHash = "sha256-PigG7gxlVxsdVDsB9AOXy+XxyPFb/y7LMkyK+x4u/II=";
  pomHash = "sha256-+DVx19mRLs2Tca98zGEapB8OLjatbPl1mj9hM5AGQ40=";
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
