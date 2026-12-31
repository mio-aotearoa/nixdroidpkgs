{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.hamcrest";
  artifactId = "hamcrest-core";
  version = "3.0";
  srcHash = "sha256-hgD+kSgt6D0apbgZARPCCLmVOci0fv6wxQkiRThSHXA=";
  pomHash = "sha256-1kyZW1baUn0+fhhmuRkNmL0QuYanfYET7EVQeZ44WqQ=";
  testClass = "HamcrestCoreTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;

    public class HamcrestCoreTest {
        @Test
        public void testDeprecatedShimClass() throws Exception {
            assertNotNull(Class.forName("org.hamcrest.core.deprecated.HamcrestCoreIsDeprecated"));
        }
    }
  '';
}
