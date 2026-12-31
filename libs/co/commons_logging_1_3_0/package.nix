{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "commons-logging";
  artifactId = "commons-logging";
  version = "1.3.0";
  srcHash = "sha256-6Tc0NotgiCgiLdqjKi+oZesTulafMG2r6kre89YsIyU=";
  pomHash = "sha256-je/afOtIiP/k1OYyeJVqGjxRS3W4Nj1nFqG9Zv6WLH8=";
  sourceExcludes = [
    "org/apache/commons/logging/impl/AvalonLogger.java"
    "org/apache/commons/logging/impl/Log4jApiLogFactory.java"
    "org/apache/commons/logging/impl/Log4JLogger.java"
    "org/apache/commons/logging/impl/LogKitLogger.java"
    "org/apache/commons/logging/impl/ServletContextCleaner.java"
    "org/apache/commons/logging/impl/Slf4jLogFactory.java"
  ];
  testClass = "CommonsLoggingTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.apache.commons.logging.Log;
    import org.apache.commons.logging.LogFactory;

    public class CommonsLoggingTest {
        @Test
        public void testGetLog() {
            Log log = LogFactory.getLog("test");
            assertNotNull(log);
        }
    }
  '';
}
