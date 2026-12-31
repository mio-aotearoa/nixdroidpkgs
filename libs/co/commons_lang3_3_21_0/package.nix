{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.apache.commons";
  artifactId = "commons-lang3";
  version = "3.21.0";
  srcHash = "sha256-4EZ/90Ervt9fEg543khM3cCvz5lbjvPnzRMu9L0QHQE=";
  pomHash = "sha256-lCCsPF77W8+ARVKnvsAKLYVxIJd/wSFR92BqZ7p6GE0=";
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
