{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.beetstra.jutf7";
  artifactId = "jutf7";
  version = "1.0.0";
  srcHash = "sha256-wNE6uzzxFelyLoZwj/D3hHiw9aaXRrPBB8LqBFOW9Cs=";
  pomHash = "sha256-Ig9H5ciGNCzmbXStLMSmsiuv5oEWTFsuBkpzzu1M5is=";
  testClass = "Jutf7Test";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import java.nio.charset.Charset;

    public class Jutf7Test {
        @Test
        public void testCharsetAvailable() {
            assertEquals("UTF-7", Charset.forName("UTF-7").name());
        }
    }
  '';
}
