{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.beust";
  artifactId = "jcommander";
  version = "1.64";
  srcHash = "sha256-DSMC7jrRwF/zQNt/DeM3DDbIOXylAATtxRa5rX0vKl0=";
  pomHash = "sha256-F84MMunPlTZ4+CCuXyrZLu85bYQPZn/JnyOtwK0l0yg=";
  testClass = "JCommanderTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.beust.jcommander.JCommander;
    import com.beust.jcommander.Parameter;

    public class JCommanderTest {
        public static class Options {
            @Parameter(names = "--name")
            String name;
        }

        @Test
        public void testParse() {
            Options options = new Options();
            new JCommander(options, "--name", "value");
            assertEquals("value", options.name);
        }
    }
  '';
}
