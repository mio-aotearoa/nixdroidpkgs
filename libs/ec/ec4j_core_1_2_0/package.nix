{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.ec4j.core";
  artifactId = "ec4j-core";
  version = "1.2.0";
  srcHash = "sha256-n3malZ9SqvgWm6Qh0frHqMK8WZ9KBbfNzUk0VUDxWAo=";
  pomHash = "sha256-2cvp6J6InW7isD5N9Q47HMIWiKDT3gT+ok5la9j2Q0s=";
  testClass = "Ec4jCoreTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.ec4j.core.EditorConfigLoader;

    public class Ec4jCoreTest {
        @Test
        public void testEditorConfigLoader() {
                        assertNotNull(EditorConfigLoader.class);
        }
    }
  '';
}
