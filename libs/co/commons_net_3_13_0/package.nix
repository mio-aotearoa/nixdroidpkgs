{
  commons_io_2_21_0,
  maven_source_jar_common,
}:
let
  classpath = [ "${commons_io_2_21_0}/commons-io-2.21.0.jar" ];
in
maven_source_jar_common {
  groupId = "commons-net";
  artifactId = "commons-net";
  version = "3.13.0";
  srcHash = "sha256-13DSvjpc+cda90PDasny73N/U9cJUKSVl2UE6zMzMxk=";
  pomHash = "sha256-r9tHmBx5exhpltH5gHQ4jSBokBy+xNbCIdfaeQX5YwE=";
  encoding = "ISO-8859-1";
  inherit classpath;
  testClasspath = classpath;
  testClass = "CommonsNetTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.apache.commons.net.util.SubnetUtils;

    public class CommonsNetTest {
        @Test
        public void testSubnetUtils() {
            SubnetUtils utils = new SubnetUtils("192.168.0.0/24");
            assertEquals("192.168.0.0", utils.getInfo().getAddress());
        }
    }
  '';
}
