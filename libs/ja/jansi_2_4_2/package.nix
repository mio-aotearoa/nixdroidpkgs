{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.fusesource.jansi";
  artifactId = "jansi";
  version = "2.4.2";
  srcHash = "sha256-WVk6wn4ItpC3DoqGUnMvbEfEiDdgrr3Hb56BRaiCi3k=";
  pomHash = "sha256-Lory+B0MmVUIvWfJid4ewhbrakdgk/WY9CFOz2ESjfA=";
  testClass = "JansiTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.fusesource.jansi.Ansi;

    public class JansiTest {
        @Test
        public void testAnsiRender() {
            assertNotNull(Ansi.ansi().toString());
        }
    }
  '';
}
