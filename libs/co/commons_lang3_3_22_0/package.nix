{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.apache.commons";
  artifactId = "commons-lang3";
  version = "3.22.0";
  srcHash = "sha256-KcS/D/EloNAjZFJ6f4WAE31YL6LgdROVwI4ZOCIFfcY=";
  pomHash = "sha256-8tGwEaoBCvG0DHx6wwZ5FMoQHxPaf5z2/GdxyKnoJRg=";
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
