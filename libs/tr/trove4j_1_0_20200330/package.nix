{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.jetbrains.intellij.deps";
  artifactId = "trove4j";
  version = "1.0.20200330";
  srcHash = "sha256-LgF06AuYnrXer8+3dAfJCKCr4fZ6gDBvmK7KYyRuVIE=";
  pomHash = "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k=";
  testClass = "TroveTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import gnu.trove.THashMap;

    public class TroveTest {
        @Test
        public void testHashMap() {
            THashMap<String, Integer> map = new THashMap<>();
            map.put("a", 1);
            assertEquals(Integer.valueOf(1), map.get("a"));
            assertEquals(1, map.size());
        }
    }
  '';
}
