{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "commons-logging";
  artifactId = "commons-logging";
  version = "1.1.1";
  srcHash = "sha256-wM2HN1M2/UHhchFZU0rCEkGQoghdf9RLbwrQpQFpbKc=";
  pomHash = "sha256-0PLhbQVOi7l63ZyiZSXrI0b2koCfzSooeH2ozrPDXug=";
  sourceExcludes = [
    "org/apache/commons/logging/impl/AvalonLogger.java"
    "org/apache/commons/logging/impl/Log4JLogger.java"
    "org/apache/commons/logging/impl/LogKitLogger.java"
    "org/apache/commons/logging/impl/ServletContextCleaner.java"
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
