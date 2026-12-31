{
  maven_source_jar_common,
  slf4j_api_2_0_13,
}:
let
  classpath = [ "${slf4j_api_2_0_13}/slf4j-api-2.0.13.jar" ];
in
maven_source_jar_common {
  groupId = "org.java-websocket";
  artifactId = "Java-WebSocket";
  version = "1.6.0";
  srcHash = "sha256-DGTNiYdwkoRngQ6KtO62uZt2tAr/2kAvqmmV8t707u8=";
  pomHash = "sha256-qOhNVTw015Pi6n5KVLBz9E3bC7RC9N1vrQzs11XRzqw=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "JavaWebSocketTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.java_websocket.drafts.Draft_6455;

    public class JavaWebSocketTest {
        @Test
        public void testDraft() {
            assertNotNull(new Draft_6455());
        }
    }
  '';
}
