{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.slf4j";
  artifactId = "slf4j-api";
  version = "2.0.7";
  srcHash = "sha256-LWwee8cP286OXG/6qqZnPsGgXhz1udeuMoW/GcyBqPE=";
  pomHash = "sha256-LUA8zw4KAtXBqGZ7DiozyN/GA4qyh7lnHdaBwgUmeYE=";
  testClass = "Slf4jApiTest";
  testSource = ''
        import org.junit.Test;
        import static org.junit.Assert.*;
        import org.slf4j.Logger;
    import org.slf4j.LoggerFactory;

        public class Slf4jApiTest {
            @Test
            public void testGetLogger() {
                            Logger logger = LoggerFactory.getLogger("test");
                assertNotNull(logger);
            }
        }
  '';
}
