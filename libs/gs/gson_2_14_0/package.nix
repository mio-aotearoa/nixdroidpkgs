{
  error_prone_annotations_2_48_0,
  maven_source_jar_common,
}:
let
  classpath = [
    "${error_prone_annotations_2_48_0}/error_prone_annotations-2.48.0.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.google.code.gson";
  artifactId = "gson";
  version = "2.14.0";
  srcHash = "sha256-pIc/DviJgcq1IMPXRJzYmmjmBfFen+RuGqLHfV+H628=";
  pomHash = "sha256-H6ASLA43MxkmQoYcNr5Mb3maeVMnojvdKSJpG26bpIA=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "GsonTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.gson.Gson;
    import com.google.gson.JsonObject;

    public class GsonTest {
        @Test
        public void testParseJson() {
            JsonObject obj = new Gson().fromJson("{\"a\":1}", JsonObject.class);
            assertEquals(1, obj.get("a").getAsInt());
            assertEquals("{\"a\":1}", new Gson().toJson(obj));
        }
    }
  '';
}
