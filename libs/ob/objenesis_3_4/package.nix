{
  jdk8_headless,
  maven_source_jar_common,
}:
maven_source_jar_common {
  groupId = "org.objenesis";
  artifactId = "objenesis";
  version = "3.4";
  srcHash = "sha256-iW+omaJiwvD35mGEgCX60iNJMApSR6wXVRCZOppe7ek=";
  pomHash = "sha256-YBfsDB6B9z2aEuv8CcMoI80HXocJWTcU60AOLwE9ilg=";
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
