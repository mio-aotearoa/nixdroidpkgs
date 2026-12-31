{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.annimon";
  artifactId = "stream";
  version = "1.2.1";
  srcHash = "sha256-LbE1Vx2CvY1bNM2rRGYQURg8RAyAfm11+AavpWi47kg=";
  pomHash = "sha256-e2Jx0uRg9qpOUIiOEe58AjD+t8eKzgkqf27PoRJgiOQ=";
  testClass = "AnnimonStreamTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.annimon.stream.Stream;

    public class AnnimonStreamTest {
        @Test
        public void testCount() {
            assertEquals(2L, Stream.of("a", "b").count());
        }
    }
  '';
}
