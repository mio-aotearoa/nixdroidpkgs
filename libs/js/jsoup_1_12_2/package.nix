{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.jsoup";
  artifactId = "jsoup";
  version = "1.12.2";
  srcHash = "sha256-3cHI1V0kaDJshRKq3aMtXPa6Is7wP45Pztuq0A5Q6nQ=";
  pomHash = "sha256-FScrfg7xOHbf3kaoqCwmMV4neJHyBL2QVHWk5PT6UsU=";
  testClass = "JsoupTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.jsoup.Jsoup;

    public class JsoupTest {
        @Test
        public void testParseText() {
            assertEquals("hi", Jsoup.parse("<p>hi</p>").text());
        }
    }
  '';
}
