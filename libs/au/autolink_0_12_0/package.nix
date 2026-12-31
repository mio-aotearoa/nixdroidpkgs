{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.nibor.autolink";
  artifactId = "autolink";
  version = "0.12.0";
  srcHash = "sha256-Wf8Fbj4AA1oxfHWyC5wePB2d0SpOcEV6PYKi+mqYdNM=";
  pomHash = "sha256-61Tilrfa+U86X551AsxtWb9PBPUPmaaeICAvKbxyVf0=";
  testClass = "AutolinkTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.nibor.autolink.LinkExtractor;
    import org.nibor.autolink.LinkSpan;

    public class AutolinkTest {
        @Test
        public void testExtractUrl() {
            LinkExtractor extractor = LinkExtractor.builder().build();
            String input = "see http://example.com now";
            LinkSpan link = extractor.extractLinks(input).iterator().next();
            assertEquals(
                "http://example.com",
                input.substring(link.getBeginIndex(), link.getEndIndex())
            );
        }
    }
  '';
}
