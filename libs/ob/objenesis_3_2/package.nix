{
  jdk8_headless,
  maven_source_jar_common,
}:
maven_source_jar_common {
  groupId = "org.objenesis";
  artifactId = "objenesis";
  version = "3.2";
  srcHash = "sha256-VqeYf1dGvYCcNj4pBVxB9UcqCGsODjIkhpPgZNELwwY=";
  pomHash = "sha256-ThCt8Ud7jHEbRbihXrlg9rRIcfXh3vOPFmgTSKoWaww=";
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
