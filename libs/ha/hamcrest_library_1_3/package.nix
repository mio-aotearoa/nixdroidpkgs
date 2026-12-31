{
  maven_source_jar_common,
  hamcrest_core_1_3,
  jdk8_headless,
}:
maven_source_jar_common {
  groupId = "org.hamcrest";
  artifactId = "hamcrest-library";
  version = "1.3";
  srcHash = "sha256-HA/4RFX1Oes8KajEMN4fb28bpLmrOcoZsZXzMgPNU5w=";
  pomHash = "sha256-HOtL+w8JiuKbk1BEsjY+ETIzE/4+0gVd+LeXN9UFYnc=";
  # Hamcrest 1.3 uses generic inference that modern javac rejects.
  jdk = jdk8_headless;
  useSourceTarget = true;
  classpath = [ "${hamcrest_core_1_3}/hamcrest-core-1.3.jar" ];
  testClasspath = [ "${hamcrest_core_1_3}/hamcrest-core-1.3.jar" ];
  testClass = "HamcrestLibraryTest";
  testSource = ''
    import org.junit.Test;
    import org.hamcrest.MatcherAssert;
    import org.hamcrest.collection.IsEmptyCollection;
    import java.util.Collections;

    public class HamcrestLibraryTest {
        @Test
        public void testCollectionMatcher() {
            MatcherAssert.assertThat(Collections.emptyList(), IsEmptyCollection.empty());
        }
    }
  '';
}
