{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.neovisionaries";
  artifactId = "nv-websocket-client";
  version = "2.14";
  srcHash = "sha256-8uijR5K0J0gfT5smO4PNGPO4hvOCsF9OxJNsFXkIyDE=";
  pomHash = "sha256-VxtLgWkSEK9H00tX7Uw/LfB5fkL15KVteQNfR1lw0Ak=";
  testClass = "NvWebSocketClientTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.neovisionaries.ws.client.WebSocketFrame;

    public class NvWebSocketClientTest {
        @Test
        public void testTextFrame() {
            WebSocketFrame frame = WebSocketFrame.createTextFrame("hello");
            assertTrue(frame.isTextFrame());
            assertEquals("hello", frame.getPayloadText());
        }
    }
  '';
}
