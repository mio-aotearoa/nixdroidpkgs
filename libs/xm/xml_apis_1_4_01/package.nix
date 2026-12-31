{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "xml-apis";
  artifactId = "xml-apis";
  version = "1.4.01";
  srcHash = "sha256-Xbi5RYnjNCg+AQdUWM+ukgmV43q5l8s7R1/QZnsxWLI=";
  pomHash = "sha256-Cagv8VCshr+jEUXgpq/YmgLkUEeF9doRLk+uFCUCDpI=";
  testClass = "XmlApisTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.w3c.dom.ElementTraversal;

    public class XmlApisTest {
        @Test
        public void testElementTraversalClass() {
            assertNotNull(ElementTraversal.class);
        }
    }
  '';
}
