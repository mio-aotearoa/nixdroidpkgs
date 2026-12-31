{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.codehaus.plexus";
  artifactId = "plexus-interpolation";
  version = "1.29";
  srcHash = "sha256-Qmnf4/rrKeCjdTNBog6zgYT9ZsMXjRTMMZ49gZj5giw=";
  pomHash = "sha256-zg1WNCl7seBl3d/ciipWdXF8COj0eD7c9YFUNxFRaTg=";
  testClass = "PlexusInterpolationTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.codehaus.plexus.interpolation.util.StringUtils;

    public class PlexusInterpolationTest {
        @Test
        public void testCapitalizeFirstLetter() {
                        assertEquals("Hello", StringUtils.capitalizeFirstLetter("hello"));
        }
    }
  '';
}
