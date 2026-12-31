{
  maven_source_jar_common,
  jsr305_3_0_2,
}:
let
  classpath = [ "${jsr305_3_0_2}/jsr305-3.0.2.jar" ];
in
maven_source_jar_common {
  groupId = "org.jsoup";
  artifactId = "jsoup";
  version = "1.14.3";
  srcHash = "sha256-ioEgZUGIzLGhDKe4TSvhM0DLdQB0OyV4lhk8GSou2OM=";
  pomHash = "sha256-UsW86oFXCKOWqs6xQZm5Z5j8MhmtBSNvAaKttMhekGE=";
  inherit classpath;
  testClasspath = classpath;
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
