{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.typesafe";
  artifactId = "config";
  version = "1.4.3";
  srcHash = "sha256-0zMFBWAcxH2X0DNJ2T3/Mshew4gbWxaKiIHGr4zrhSo=";
  pomHash = "sha256-tn6vqd0iD/h9ANumiACDpSlqXgxsAxA/XUuOHaEDD/M=";
  testClass = "ConfigTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.typesafe.config.ConfigFactory;

    public class ConfigTest {
        @Test
        public void testEmptyConfig() {
            assertTrue(ConfigFactory.empty().isEmpty());
        }
    }
  '';
}
