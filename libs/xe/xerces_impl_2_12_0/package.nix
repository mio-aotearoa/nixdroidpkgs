{
  maven_source_jar_common,
  xml_apis_1_4_01,
}:
let
  classpath = [ "${xml_apis_1_4_01}/xml-apis-1.4.01.jar" ];
in
maven_source_jar_common {
  groupId = "xerces";
  artifactId = "xercesImpl";
  version = "2.12.0";
  srcHash = "sha256-u7gZqElvhVJs7DwpuTDfl862wjBg0FcDDyyJ7+F9fHQ=";
  pomHash = "sha256-E467M8znCA/VzbT7kKDuVQFz1+jUECTajA14ixRgofM=";
  sourceExcludes = [ "org/apache/xerces/util/XMLCatalogResolver.java" ];
  inherit classpath;
  testClasspath = classpath;
  testClass = "XercesImplTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import java.io.StringReader;
    import org.xml.sax.InputSource;
    import org.apache.xerces.parsers.DOMParser;

    public class XercesImplTest {
        @Test
        public void testParse() throws Exception {
            DOMParser parser = new DOMParser();
            parser.parse(new InputSource(new StringReader("<root/>")));
            assertEquals("root", parser.getDocument().getDocumentElement().getNodeName());
        }
    }
  '';
}
