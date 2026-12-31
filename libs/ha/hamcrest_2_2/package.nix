{
  maven_source_jar_common,
  jdk8_headless,
}:
maven_source_jar_common {
  groupId = "org.hamcrest";
  artifactId = "hamcrest";
  version = "2.2";
  srcHash = "sha256-9J5pfbxwWR+RqQ3X90H1eA9T9j80pBbWqYeUmdTWZq8=";
  # Hamcrest 2.2 uses generic inference that modern javac rejects.
  jdk = jdk8_headless;
  useSourceTarget = true;
  pomHash = "sha256-s2E3N2xLP8923DN+KhvFtpGirBqpZqtdJiCak4EvpX0=";
  testClass = "HamcrestTest";
  testSource = ''

    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.hamcrest.MatcherAssert;
    import org.hamcrest.Matchers;

    public class HamcrestTest {
        @Test
        public void testEqualMatcher() {
            MatcherAssert.assertThat("x", Matchers.equalTo("x"));
        }
    }
  '';
}
