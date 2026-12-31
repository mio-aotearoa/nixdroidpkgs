{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.codehaus.woodstox";
  artifactId = "stax2-api";
  version = "4.2.1";
  srcHash = "sha256-8SFY7Z80ri6VkWvfbkJ3cZ41SyUiwOZyCykBInP2xu0=";
  pomHash = "sha256-edpBDIwPRqP46K2zDWwkzNYGW272v96HvZfpiB6gouc=";
  testClass = "Stax2ApiTest";
  testSource = ''

    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.codehaus.stax2.XMLInputFactory2;

    public class Stax2ApiTest {
        @Test
        public void testClassExists() {
            assertNotNull(XMLInputFactory2.class);
        }
    }
  '';
}
