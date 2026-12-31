{
  jdk8_headless,
  maven_source_jar_common,
}:
maven_source_jar_common {
  groupId = "org.objenesis";
  artifactId = "objenesis";
  version = "2.6";
  srcHash = "sha256-Utn026UxZ3/AdO/wDqB/IqHULlqXzJ6FccTNPUWba+A=";
  pomHash = "sha256-TBMHkJ3GLfG9kfB1UD+L3vWuRF4TNT8XUq+USL6h0/E=";
  jdk = jdk8_headless;
  useSourceTarget = true;
  testClass = "ObjenesisTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.objenesis.ObjenesisStd;

    public class ObjenesisTest {
        @Test
        public void testNewInstance() {
            StringBuilder builder = new ObjenesisStd().newInstance(StringBuilder.class);
            assertNotNull(builder);
            assertEquals(0, builder.length());
        }
    }
  '';
}
