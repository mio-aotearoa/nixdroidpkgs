{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.google.zxing";
  artifactId = "core";
  version = "3.6.0";
  srcHash = "sha256-E+zbwnzSR38/nW65m5NCwguP1MwqM745r2SyAEgUsXg=";
  pomHash = "sha256-qIQlXVogL5U2ks96nfNPYX/dQ0iQuAfmudILO7GoEQU=";
  testClass = "ZxingCoreTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.zxing.BarcodeFormat;
    import com.google.zxing.common.BitMatrix;
    import com.google.zxing.MultiFormatWriter;

    public class ZxingCoreTest {
        @Test
        public void testEncodeQr() throws Exception {
            BitMatrix matrix = new MultiFormatWriter().encode("hello", BarcodeFormat.QR_CODE, 50, 50);
            assertEquals(50, matrix.getWidth());
            assertEquals(50, matrix.getHeight());
        }
    }
  '';
}
