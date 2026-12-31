{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.palantir.javapoet";
  artifactId = "javapoet";
  version = "0.12.0";
  release = "17";
  srcHash = "sha256-9li4mpZsM6eLBJffBUPQiYFA2wLwLlRI5q9iPAsx8lY=";
  pomHash = "sha256-cjrqkxI+9Td7ed5zw2xfEd3iTfd54oogcTUvglDgaEs=";
  testClass = "JavaPoetTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.palantir.javapoet.ClassName;

    public class JavaPoetTest {
        @Test
        public void testClassName() {
            ClassName name = ClassName.get("java.lang", "String");
            assertEquals("java.lang.String", name.canonicalName());
        }
    }
  '';
}
