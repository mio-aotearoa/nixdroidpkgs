{
  xpp3_1_1_4c,
  maven_source_jar_common,
}:
let
  classpath = [ "${xpp3_1_1_4c}/xpp3-1.1.4c.jar" ];
in
maven_source_jar_common {
  groupId = "net.sf.kxml";
  artifactId = "kxml2";
  version = "2.3.0";
  srcHash = "sha256-hUlTZmZhWLWJYeiRHO0PbzvJLx6+6GVRi0k/25B2AlA=";
  pomHash = "sha256-Mc5gb06VGJNimbsNJ8l4+mHhhf0d58mHT+lZpT40poU=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "Kxml2Test";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.kxml2.io.KXmlParser;
    import org.xmlpull.v1.XmlPullParser;

    public class Kxml2Test {
        @Test
        public void testParseXml() throws Exception {
            KXmlParser parser = new KXmlParser();
            parser.setInput(new java.io.StringReader("<root><a/></root>"));
            assertEquals(XmlPullParser.START_TAG, parser.nextTag());
            assertEquals("root", parser.getName());
            assertEquals(XmlPullParser.START_TAG, parser.nextTag());
            assertEquals("a", parser.getName());
        }
    }
  '';
}
