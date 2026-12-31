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
  version = "2.41.0";
  srcHash = "sha256-6LiW6qg1GPeAj1b/rJ9LDHarv9sIw/K5GmwdqcvwW30=";
  release = "17";
  pomHash = "sha256-11fA40BijMsg5voOquE1a5sJNMGb3K92zh/j7XUXflo=";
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
