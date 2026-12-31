{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "stax";
  artifactId = "stax";
  version = "1.2.0";
  srcHash = "sha256-36CCAchuBOuTuvcmrzSV78wwcJ9qNbqQLETfvDYmahE=";
  pomHash = "sha256-pu5SlwjCYff7ousMf3gPr4eWF3zQReYkZZtZvTand6M=";
  encoding = "ISO-8859-1";
  testClass = "StaxTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import javax.xml.stream.XMLInputFactory;
    import javax.xml.stream.XMLStreamReader;
    import com.bea.xml.stream.MXParserFactory;

    public class StaxTest {
        @Test
        public void testCreateParser() throws Exception {
            XMLInputFactory factory = new MXParserFactory();
            XMLStreamReader reader = factory.createXMLStreamReader(new java.io.StringReader("<root/>"));
            assertNotNull(reader);
        }
    }
  '';
}
