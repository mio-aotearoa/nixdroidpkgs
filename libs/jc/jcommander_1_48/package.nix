{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.beust";
  artifactId = "jcommander";
  version = "1.48";
  srcHash = "sha256-A0QBhJ4DWoedvUwZNySafQx6YcVL+eZoGHcY5Wdw7LM=";
  pomHash = "sha256-EH4aAn6KszS4H7KJYGDba68y430uME5glCNtPn6ymQM=";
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
