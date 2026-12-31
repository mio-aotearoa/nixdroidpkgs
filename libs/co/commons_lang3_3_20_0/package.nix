{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.apache.commons";
  artifactId = "commons-lang3";
  version = "3.20.0";
  srcHash = "sha256-7sJF6CDsKACheAz3Vq77QnwcYXDgaQLmesFbaRDOYzU=";
  pomHash = "sha256-fKg7JwnB56ngO1ds1BQiGQN5SJqAhm5UL4yLlVQRoqo=";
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
