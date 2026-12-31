{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.json";
  artifactId = "json";
  version = "20260814";
  srcHash = "sha256-YvP9LUbALrbrQpoe9uMAln158TZrY7byRAc6NVXGNmQ=";
  pomHash = "sha256-YZN+JdJh+T0W6Nn1zNsbcAeA7BzLSHZERlRzZijGIJU=";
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
