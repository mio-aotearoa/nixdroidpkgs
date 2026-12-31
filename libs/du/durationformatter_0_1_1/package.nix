{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.github.pfichtner";
  artifactId = "durationformatter";
  version = "0.1.1";
  srcHash = "sha256-QgO+kymGOWQK4Oi61SYwXFZSLVLnGYn/mVpwJeEVOIE=";
  pomHash = "sha256-oiCiewaIEVV6o1Yoz00bWQppbtnbKUZlMSxEYeJN1Pg=";
  testClass = "DurationFormatterTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.github.pfichtner.durationformatter.DurationFormatter;

    public class DurationFormatterTest {
        @Test
        public void testFormatDuration() {
            String formatted = DurationFormatter.DIGITS.formatMillis(90000);
            assertNotNull(formatted);
            assertTrue(formatted.contains("1"));
        }
    }
  '';
}
