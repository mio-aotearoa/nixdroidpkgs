{
  jdk8_headless,
  maven_source_jar_common,
}:
maven_source_jar_common {
  groupId = "org.objenesis";
  artifactId = "objenesis";
  version = "3.3";
  srcHash = "sha256-0GFk+MoALI7xk87y1oKCIBTdMwUFYWr5Oj+2Qib8Ex0=";
  pomHash = "sha256-ugxA2iZpoEi24k73BmpHHw+8v8xQnmo+hWyk3fphStM=";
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
