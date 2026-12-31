{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "io.nayuki";
  artifactId = "qrcodegen";
  version = "1.8.0";
  srcHash = "sha256-noLnvVss+3AgYaUFz+O7YL7zFtD1cYcX1r8iLwbz2SE=";
  pomHash = "sha256-0Sm7vlmpZXh97pitFCHsfV8wvd/AfiNUEVVfDleShPU=";
  testClass = "QrCodegenTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import io.nayuki.qrcodegen.QrCode;

    public class QrCodegenTest {
        @Test
        public void testEncodeText() {
                        QrCode qr = QrCode.encodeText("hello", QrCode.Ecc.LOW);
            assertNotNull(qr);
        }
    }
  '';
}
