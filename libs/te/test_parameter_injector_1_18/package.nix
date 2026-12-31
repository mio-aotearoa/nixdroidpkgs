{
  guava_33_4_0_jre,
  snakeyaml_2_7,
  error_prone_annotations_2_47_0,
  jsr305_3_0_2,
  auto_value_annotations_1_6_3,
  junit_4,
  maven_source_jar_common,
}:
let
  classpath = [
    "${guava_33_4_0_jre}/guava-33.4.0-jre.jar"
    "${junit_4}/share/java/junit.jar"
    "${snakeyaml_2_7}/snakeyaml-2.7.jar"
    "${error_prone_annotations_2_47_0}/error_prone_annotations-2.47.0.jar"
    "${jsr305_3_0_2}/jsr305-3.0.2.jar"
    "${auto_value_annotations_1_6_3}/auto-value-annotations-1.6.3.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.google.testparameterinjector";
  artifactId = "test-parameter-injector";
  version = "1.18";
  srcHash = "sha256-RK8qfgTPd9BLAPpiKjkGSYXso7n8tTvZsoJbiNYdmRM=";
  pomHash = "sha256-3gVzL73LWwXhmYWrwKKE5Bvj7GhTh9BPhIil5lBOoI4=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "TestParameterInjectorTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.testing.junit.testparameterinjector.TestParameter;

    public class TestParameterInjectorTest {
        public void sample(@TestParameter({"a", "b"}) String value) {
        }

        @Test
        public void testAnnotationValues() throws Exception {
            TestParameter parameter = TestParameterInjectorTest.class
                .getDeclaredMethod("sample", String.class)
                .getParameters()[0]
                .getAnnotation(TestParameter.class);
            assertNotNull(parameter);
            assertArrayEquals(new String[] { "a", "b" }, parameter.value());
        }
    }
  '';
}
