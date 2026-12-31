{
  commons_lang3_3_22_0,
  maven_source_jar_common,
}:
let
  classpath = [ "${commons_lang3_3_22_0}/commons-lang3-3.22.0.jar" ];
in
maven_source_jar_common {
  groupId = "org.apache.commons";
  artifactId = "commons-text";
  version = "1.12.0";
  srcHash = "sha256-GR/vEZpflsnqmYRfNen+xhudTaojWSgCu5iU8u/uTxM=";
  pomHash = "sha256-stQ0HJIZgcs11VcPT8lzKgijSxUo3uhMBQfH8nGaM08=";
  encoding = "ISO-8859-1";
  inherit classpath;
  testClasspath = classpath;
  testClass = "CommonsTextTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import java.util.HashMap;
    import org.apache.commons.text.StringSubstitutor;

    public class CommonsTextTest {
        @Test
        public void testStringSubstitution() {
            HashMap<String, String> values = new HashMap<>();
            values.put("name", "World");
            assertEquals("Hello World", StringSubstitutor.replace("Hello ''${name}", values));
        }
    }
  '';
}
