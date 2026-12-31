{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "co.nstant.in";
  artifactId = "cbor";
  version = "0.8";
  srcHash = "sha256-zRbh76h/qnviIuUOeqvqRLzuklMr0jJwzaF+/DvMTBU=";
  pomHash = "sha256-zWTvuS6H8twFn4VTdDb3LFd1DDWNbfNR7GKCnqymIaQ=";
  testClass = "CborTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import java.io.ByteArrayOutputStream;
    import java.util.List;
    import co.nstant.in.cbor.CborDecoder;
    import co.nstant.in.cbor.CborEncoder;
    import co.nstant.in.cbor.model.DataItem;
    import co.nstant.in.cbor.model.UnsignedInteger;

    public class CborTest {
        @Test
        public void testRoundTrip() throws Exception {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            new CborEncoder(out).encode(new UnsignedInteger(42));
            List<DataItem> items = new CborDecoder(
                new java.io.ByteArrayInputStream(out.toByteArray())
            ).decode();
            assertEquals(1, items.size());
            assertEquals(new java.math.BigInteger("42"), ((UnsignedInteger) items.get(0)).getValue());
        }
    }
  '';
}
