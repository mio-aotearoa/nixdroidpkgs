{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "io.github.java-diff-utils";
  artifactId = "java-diff-utils";
  version = "4.12";
  srcHash = "sha256-+iQhe26qEVoF1KjwAD/pE8YnFsohhNLk8X3kp9QqiCI=";
  pomHash = "sha256-wm4JftyOxoBdExmBfSPU5JbMEBXMVdxSAhEtj2qRZfw=";
  testClass = "JavaDiffUtilsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.github.difflib.DiffUtils;
    import java.util.Arrays;

    public class JavaDiffUtilsTest {
        @Test
        public void testDiff() {
            assertEquals(1, DiffUtils.diff(
                Arrays.asList("a", "b"),
                Arrays.asList("a", "c")
            ).getDeltas().size());
        }
    }
  '';
}
