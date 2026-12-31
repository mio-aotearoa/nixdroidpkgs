{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.yaml";
  artifactId = "snakeyaml";
  version = "2.4";
  srcHash = "sha256-CjxTfobLsTqaMasTjBPO4LLCztwX26OODcHySiBT2K8=";
  pomHash = "sha256-4VSjIxzWzeaKq/J0/RiWTUmpwaX16e079HHprnvfCOY=";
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
