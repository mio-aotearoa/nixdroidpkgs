{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.json";
  artifactId = "json";
  version = "20251224";
  srcHash = "sha256-o4DDlgOFYMjHmTyebhKNSZsK68IYlp1HETAT8BNQgiA=";
  pomHash = "sha256-Rhgi8mN18iB0W41b05kTyUA0rCDqJCvT+K7tetuArYI=";
  testClass = "JsonTest";
  testSource = ''

    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.json.JSONObject;

    public class JsonTest {
        @Test
        public void testJsonObject() {
            JSONObject obj = new JSONObject().put("a", 1);
            assertEquals(1, obj.getInt("a"));
        }
    }
  '';
}
