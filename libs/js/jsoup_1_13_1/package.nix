{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.jsoup";
  artifactId = "jsoup";
  version = "1.13.1";
  srcHash = "sha256-RpeEv5oFOJe5sIl+aoFlgK8U+8BvJNwgm58UDH6c0Fs=";
  pomHash = "sha256-s1olAHIHNjnvUdmIlWtGeXQc17RT84Rmsd+tw/1JmOs=";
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
