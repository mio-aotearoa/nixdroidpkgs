{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.yaml";
  artifactId = "snakeyaml";
  version = "1.33";
  srcHash = "sha256-D9E5iVx1LWJmELwpZBIJ3FEbWR8dRrLK5qWRk2JVVeQ=";
  pomHash = "sha256-6n1I/UUyGmAz2XzSiBhtSOXpLMDHBm5ziNfEzrSvWVc=";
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
