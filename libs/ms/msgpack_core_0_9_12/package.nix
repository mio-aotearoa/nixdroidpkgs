{
  maven_source_jar_common,
  jdk8_headless,
}:
maven_source_jar_common {
  groupId = "org.msgpack";
  artifactId = "msgpack-core";
  version = "0.9.12";
  srcHash = "sha256-8/8DRciJKhftWyVFKBBzN4PDd9iS6x9gzkhMadX+6AM=";
  pomHash = "sha256-QOy3zxhJEA12WVxAczXjf1GKLF1Mwei5s2KC85XF7R0=";
  jdk = jdk8_headless;
  useSourceTarget = true;
  testClass = "MsgpackTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import java.io.ByteArrayOutputStream;
    import org.msgpack.core.MessagePack;
    import org.msgpack.core.MessagePacker;
    import org.msgpack.core.MessageUnpacker;

    public class MsgpackTest {
        @Test
        public void testRoundTrip() throws Exception {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            MessagePacker packer = MessagePack.newDefaultPacker(out);
            packer.packInt(42);
            packer.packString("hello");
            packer.close();
            MessageUnpacker unpacker = MessagePack.newDefaultUnpacker(out.toByteArray());
            assertEquals(42, unpacker.unpackInt());
            assertEquals("hello", unpacker.unpackString());
            unpacker.close();
        }
    }
  '';
}
