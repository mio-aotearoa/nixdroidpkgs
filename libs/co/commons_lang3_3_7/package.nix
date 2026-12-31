{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.apache.commons";
  artifactId = "commons-lang3";
  version = "3.7";
  srcHash = "sha256-jEhSnWF3jO57ROHFhYyIer7VOV9dE9bVKTHRSrIvAX8=";
  pomHash = "sha256-Fr9j6G9eoEBOie0PZUsJFb6gAwEprqlTHXQ2m3H3ZNo=";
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
