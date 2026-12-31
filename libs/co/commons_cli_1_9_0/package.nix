{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "commons-cli";
  artifactId = "commons-cli";
  version = "1.9.0";
  srcHash = "sha256-1VEEbWq/AabNJ8rLYHsyDaqQreG3puluqY0UKxjZFw4=";
  pomHash = "sha256-PMh7avgVCPVYnmsgWRve5eYqt1AovaYEKvymdpwNN48=";
  testClass = "CommonsCliTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.apache.commons.cli.CommandLine;
    import org.apache.commons.cli.DefaultParser;
    import org.apache.commons.cli.Options;

    public class CommonsCliTest {
        @Test
        public void testParseOption() throws Exception {
            Options options = new Options();
            options.addOption("v", "verbose", false, "verbose output");
            CommandLine line = new DefaultParser().parse(options, new String[] { "-v" });
            assertTrue(line.hasOption("v"));
        }
    }
  '';
}
