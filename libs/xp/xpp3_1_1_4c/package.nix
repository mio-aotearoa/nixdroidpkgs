{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "xpp3";
  artifactId = "xpp3";
  version = "1.1.4c";
  srcHash = "sha256-ETyBdM2pY6qMnkb1mUWDjb4aCUzHNuR21kBFPgfZ6cY=";
  pomHash = "sha256-TlRiL13A+LbFHihlAmjwAeO1XQdsjjqdlzHAUIIMCj0=";
  testClass = "Xpp3Test";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.xmlpull.v1.XmlPullParser;
    import org.xmlpull.v1.XmlPullParserFactory;

    public class Xpp3Test {
        @Test
        public void testFactoryCreatesParser() throws Exception {
            XmlPullParser parser = XmlPullParserFactory.newInstance().newPullParser();
            assertNotNull(parser);
            parser.setInput(new java.io.StringReader("<root/>"));
            assertEquals(XmlPullParser.START_TAG, parser.nextTag());
            assertEquals("root", parser.getName());
        }
    }
  '';
}
