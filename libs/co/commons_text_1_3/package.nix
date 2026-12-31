{
  commons_lang3_3_7,
  maven_source_jar_common,
}:
let
  classpath = [ "${commons_lang3_3_7}/commons-lang3-3.7.jar" ];
in
maven_source_jar_common {
  groupId = "org.apache.commons";
  artifactId = "commons-text";
  version = "1.3";
  srcHash = "sha256-4zxcTcthaVE/YjrpsOQPpaJ5CRni+Icc5Lxc8CdlGug=";
  pomHash = "sha256-3usrqXAeSV3DHTJjPrhrlLJLCpbg3Gf7h+cGLxUwJ6o=";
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
