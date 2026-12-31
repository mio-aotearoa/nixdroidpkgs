{
  maven_source_jar_common,
  hamcrest_core_2_2,
}:
let
  classpath = [ "${hamcrest_core_2_2}/hamcrest-core-2.2.jar" ];
in
maven_source_jar_common {
  groupId = "org.hamcrest";
  artifactId = "hamcrest-library";
  version = "2.2";
  srcHash = "sha256-iL9iaFaqFiLKYrLi6syafJE+/f8Xw0Cxb0dmLGxa1aw=";
  pomHash = "sha256-9YrYNdJCZDElnYbk/jpPUWHmcdkWxcvs81c4vN6C/P8=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "HamcrestLibraryTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;

    public class HamcrestLibraryTest {
        @Test
        public void testDeprecatedMarkerClass() throws Exception {
            assertNotNull(Class.forName("org.hamcrest.library.deprecated.HamcrestLibraryIsDeprecated"));
        }
    }
  '';
}
