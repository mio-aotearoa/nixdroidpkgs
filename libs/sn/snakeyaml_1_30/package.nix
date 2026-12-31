{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.yaml";
  artifactId = "snakeyaml";
  version = "1.30";
  srcHash = "sha256-BCeUmF8B7Rk+Em0ruRK00JjBJfOoEljohhVxU747VYo=";
  pomHash = "sha256-0+X9/5DsWNN/0raWIw80VvDY+OHV6e6RGxnmkErg6/4=";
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
