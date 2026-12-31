{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.yaml";
  artifactId = "snakeyaml";
  version = "2.7";
  srcHash = "sha256-97ly38PVGtCK8vam6Ci07USccYq2tXZzI45tBGChpiY=";
  pomHash = "sha256-Wei7/UPjVBwaPibxaMleyP7gB225Gs+k147elVCfJrQ=";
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
