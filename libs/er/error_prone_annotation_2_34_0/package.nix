{
  maven_source_jar_common,
  guava_33_6_0_jre,
}:
let
  classpath = [ "${guava_33_6_0_jre}/guava-33.6.0-jre.jar" ];
in
maven_source_jar_common {
  groupId = "com.google.errorprone";
  artifactId = "error_prone_annotation";
  version = "2.34.0";
  srcHash = "sha256-SUKe9I/hKDdjRJsZ4aCU+IfrB9cuoXEJvd6WoWOybog=";
  pomHash = "sha256-Q5lizCgRD6rxdyHB/0xYjTHsbzoai/rQNbQhWkxAj90=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "ErrorProneAnnotationTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.errorprone.BugPattern;

    public class ErrorProneAnnotationTest {
        @Test
        public void testBugPatternAnnotation() {
            assertTrue(BugPattern.class.isAnnotation());
        }
    }
  '';
}
