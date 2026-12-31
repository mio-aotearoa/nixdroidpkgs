{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.github.bumptech.glide";
  artifactId = "annotations";
  version = "4.11.0";
  srcHash = "sha256-eeXORqpgBCifH1W1qLn1a+VcBRj5jfuOFYFgoc8k2Mw=";
  pomHash = "sha256-yV5x0xfVKLkTP7ygiR1R1KPfmHu16cb8Ovf9fMCCfIg=";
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
