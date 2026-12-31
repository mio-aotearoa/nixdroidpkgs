{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.apache.commons";
  artifactId = "commons-lang3";
  version = "3.14.0";
  srcHash = "sha256-qzuGr7iY8QJtvkOq9x6cHXGexS1uQYh7Ni2Gd3wpm28=";
  pomHash = "sha256-EQQ4hjutN8KPkGv4cBbjjHqMdYujIeCdEdxaI2Oo554=";
  encoding = "ISO-8859-1";
  testClass = "CommonsLang3Test";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.apache.commons.lang3.StringUtils;

    public class CommonsLang3Test {
        @Test
        public void testCapitalize() {
            assertEquals("Hello", StringUtils.capitalize("hello"));
        }
    }
  '';
}
