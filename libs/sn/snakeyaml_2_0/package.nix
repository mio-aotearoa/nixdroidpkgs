{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.yaml";
  artifactId = "snakeyaml";
  version = "2.0";
  srcHash = "sha256-mzNvd3GO6AIl09h4/lq3U+mGNhT7hOPoWdUUMt3kMZk=";
  pomHash = "sha256-Q8dh+StUnIsI+5kggCU+SfCpg+VE7wZjwfT51o61JhY=";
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
