{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.nibor.autolink";
  artifactId = "autolink";
  version = "0.10.0";
  srcHash = "sha256-l3beGDh9toNphz8mRv57pzGK+wTC+i/Yw8yKnCdnqPI=";
  pomHash = "sha256-sEv9glJXPUuoEX/BU/QDWXgIa6r1+HCaD+Qzl0g7M48=";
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
