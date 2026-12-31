{
  maven_source_jar_common,
  slf4j_api_1_7_25,
}:
let
  classpath = [ "${slf4j_api_1_7_25}/slf4j-api-1.7.25.jar" ];
in
maven_source_jar_common {
  groupId = "org.jmdns";
  artifactId = "jmdns";
  version = "3.5.5";
  srcHash = "sha256-8vwPpM5Z/Ft+d1m8V1Fh5yLv4Df/la3SRDermlAEXa8=";
  pomHash = "sha256-bQIQbpkKWGMuq2ujjSce09Gei6OubT8uM113G2FW8hY=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "JmdnsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import javax.jmdns.JmDNS;

    public class JmdnsTest {
        @Test
        public void testJmDNSClass() {
            assertNotNull(JmDNS.class);
        }
    }
  '';
}
