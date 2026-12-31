{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.hamcrest";
  artifactId = "hamcrest-core";
  version = "2.2";
  srcHash = "sha256-NeG/FxCkEDhCCbREgHN0dFTjMgr6wcwd5z5dMLATbHo=";
  pomHash = "sha256-9/3i//UQGl/Do54ogQuRHC2iAt3CvVB2X4nnxv+M590=";
  testClass = "HamcrestCoreTest";
  testSource = ''

    import org.junit.Test;
    import static org.junit.Assert.*;

    public class HamcrestCoreTest {
        @Test
        public void testDeprecatedPlaceholderExists() throws Exception {
            assertNotNull(Class.forName("org.hamcrest.core.deprecated.HamcrestCoreIsDeprecated"));
        }
    }
  '';
}
