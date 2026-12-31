{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.yaml";
  artifactId = "snakeyaml";
  version = "2.6";
  srcHash = "sha256-zXGf8+Uu7EjvfFQbpPF4wu/w9nGf0Kvk9ORL3kETjKI=";
  pomHash = "sha256-J3Ow6UiWTSHjew4dzzkCXmJ7hz4M5qoqR+I8N0MD4MQ=";
  testClass = "SnakeYamlTest";
  testSource = ''

    import org.junit.Test;
    import static org.junit.Assert.*;
    import java.util.Map;
    import org.yaml.snakeyaml.Yaml;

    public class SnakeYamlTest {
        @Test
        public void testLoad() {
            Map<?, ?> value = new Yaml().load("a: 1");
            assertEquals(1, value.get("a"));
        }
    }
  '';
}
