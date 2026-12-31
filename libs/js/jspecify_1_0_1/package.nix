{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.jspecify";
  artifactId = "jspecify";
  version = "1.0.1";
  srcHash = "sha256-IwxJGqxtKit+ZraNQzGx0mJvG/OjcsM7visHcpfkbEU=";
  release = "9";
  pomHash = "sha256-VbOL8aex2OpRjPL0866aqiNuYbvwtr0x/7SXU6BZ3V4=";
  testClass = "JSpecifyTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.jspecify.annotations.Nullable;

    public class JSpecifyTest {
        @Test
        public void testNullableAnnotation() {
                        assertNotNull(Nullable.class);
        }
    }
  '';
}
