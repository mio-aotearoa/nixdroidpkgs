{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.jvnet.staxex";
  artifactId = "stax-ex";
  version = "1.8.1";
  srcHash = "sha256-EzPVkUFKpJRCXkn64fPLiuxrWBSJVjU+8dC1P6xJEpw=";
  pomHash = "sha256-j8hPNs5tps6MiTtlOBmaf2mmmgcG2bF6PuajoJRS7tY=";
  testClass = "StaxExTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.jvnet.staxex.util.DOMStreamReader;
    import javax.xml.parsers.DocumentBuilderFactory;
    import org.w3c.dom.Document;
    import org.w3c.dom.Element;

    public class StaxExTest {
        @Test
        public void testCreateDomStreamReader() throws Exception {
            Document doc = DocumentBuilderFactory.newInstance().newDocumentBuilder().newDocument();
            Element root = doc.createElement("root");
            doc.appendChild(root);
            DOMStreamReader reader = new DOMStreamReader(root);
            assertNotNull(reader);
        }
    }
  '';
}
