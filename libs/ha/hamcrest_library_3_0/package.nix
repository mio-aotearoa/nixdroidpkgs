{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.hamcrest";
  artifactId = "hamcrest-library";
  version = "3.0";
  srcHash = "sha256-FP05cl3xG2R47rjkkxUsF0CsvNqEw9cthigWbgdsVkQ=";
  pomHash = "sha256-LiZA5HtKiKLnJ9PeQ1BKYIlZjWVCt8iOmk5tSnlyOG4=";
  testClass = "HamcrestLibraryTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;

    public class HamcrestLibraryTest {
        @Test
        public void testDeprecatedShimClass() throws Exception {
            assertNotNull(Class.forName("org.hamcrest.library.deprecated.HamcrestLibraryIsDeprecated"));
        }
    }
  '';
}
