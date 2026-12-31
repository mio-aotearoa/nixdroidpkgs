{
  maven_source_jar_common,
  jdk11_headless,
  checker_qual_3_19_0,
  error_prone_annotations_2_47_0,
}:
let
  classpath = [
    "${checker_qual_3_19_0}/checker-qual-3.19.0.jar"
    "${error_prone_annotations_2_47_0}/error_prone_annotations-2.47.0.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.github.ben-manes.caffeine";
  artifactId = "caffeine";
  version = "2.9.3";
  srcHash = "sha256-nHD6OHStJryh4HG362mpbTf21UTtp0O0sA6gUPN3sNA=";
  pomHash = "sha256-b6TxwQGSgG+O8FtdS+e9n1zli4dvZDZNTpDD/AkjI9w=";
  jdk = jdk11_headless;
  useSourceTarget = true;
  inherit classpath;
  testClasspath = classpath;
  testClass = "CaffeineTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.github.benmanes.caffeine.cache.Cache;
    import com.github.benmanes.caffeine.cache.Caffeine;

    public class CaffeineTest {
        @Test
        public void testCache() {
            Cache<String, Integer> cache = Caffeine.newBuilder().maximumSize(10).build();
            cache.put("a", 1);
            assertEquals(Integer.valueOf(1), cache.getIfPresent("a"));
            cache.invalidate("a");
            assertNull(cache.getIfPresent("a"));
        }
    }
  '';
}
