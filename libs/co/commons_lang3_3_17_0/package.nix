{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.apache.commons";
  artifactId = "commons-lang3";
  version = "3.17.0";
  srcHash = "sha256-X9ysIa0yl2YFSpU2fXWD383Kc30iHV4BpfKhmMBMaxg=";
  pomHash = "sha256-NRxuSUDpObHzMN9H9g8Tujg9uB7gCBga9UHzoqbSpWw=";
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
