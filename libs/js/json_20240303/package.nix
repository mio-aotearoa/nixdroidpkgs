{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.json";
  artifactId = "json";
  version = "20240303";
  srcHash = "sha256-MHjURx4749y9B7PPHPC2EBWNRgXBFRw9vyeiSMmqBMw=";
  pomHash = "sha256-mUuvXYm/TKpc6WjkxOqxNcj5eD7PTSt7Dp0cik3fHk8=";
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
