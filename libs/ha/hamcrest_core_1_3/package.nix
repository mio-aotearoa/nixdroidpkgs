{
  maven_source_jar_common,
  jdk8_headless,
}:
maven_source_jar_common {
  groupId = "org.hamcrest";
  artifactId = "hamcrest-core";
  version = "1.3";
  srcHash = "sha256-4iPS2Puv1mBXqISMyUIi1jw87dZSzEjt3Aq1w5wPhN8=";
  pomHash = "sha256-/eOGp5BRc6GxA95quCBydYS1DQ4yKC4nl3h8IKZP+pM=";
  # Hamcrest 1.3 uses generic inference that modern javac rejects.
  jdk = jdk8_headless;
  useSourceTarget = true;
  testClass = "HamcrestCoreTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.hamcrest.CoreMatchers;
    import org.hamcrest.MatcherAssert;

    public class HamcrestCoreTest {
        @Test
        public void testCoreMatcher() {
            MatcherAssert.assertThat("hamcrest", CoreMatchers.is("hamcrest"));
            MatcherAssert.assertThat("hamcrest", CoreMatchers.containsString("mcr"));
        }
    }
  '';
}
