{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.json";
  artifactId = "json";
  version = "20260522";
  srcHash = "sha256-+BYruB5wAYm6E67Nx2qqp6HZE0li9nS8Krda4s+nqbA=";
  pomHash = "sha256-j01+10qTQOg01u8Up7LrSz3PI2j6vEBe5kZtS8ge+YE=";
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
