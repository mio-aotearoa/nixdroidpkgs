{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.json";
  artifactId = "json";
  version = "20250517";
  srcHash = "sha256-6UbxgCSmRlP2UU2HBiAbR5yQi7Ks4E7qsP4xRXIVFKQ=";
  pomHash = "sha256-caH7hqKwVTejz8HIfbQtA279u/x+nDSbY10hrB+odqc=";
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
