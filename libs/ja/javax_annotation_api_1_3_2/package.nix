{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "javax.annotation";
  artifactId = "javax.annotation-api";
  version = "1.3.2";
  srcHash = "sha256-Eolx5S4NhKZuO24EnauK17LFi34a03+i3r09QMKUe5U=";
  pomHash = "sha256-RqSiUcpAbnjkhT16K66DKChEpJkoUUOe6aHyNxbwa5c=";
  testClass = "JavaxAnnotationApiTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import javax.annotation.Resource;

    public class JavaxAnnotationApiTest {
        @Resource(name = "dataSource")
        static class Bean {
        }

        @Test
        public void testResourceAnnotation() {
            Resource resource = Bean.class.getAnnotation(Resource.class);
            assertNotNull(resource);
            assertEquals("dataSource", resource.name());
        }
    }
  '';
}
