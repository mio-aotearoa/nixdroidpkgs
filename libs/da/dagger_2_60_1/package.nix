{
  maven_source_jar_common,
  jakarta_inject_api_2_0_1,
  javax_inject_1,
  jspecify_1_0_0,
}:
let
  classpath = [
    "${jakarta_inject_api_2_0_1}/jakarta.inject-api-2.0.1.jar"
    "${javax_inject_1}/javax.inject-1.jar"
    "${jspecify_1_0_0}/jspecify-1.0.0.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.google.dagger";
  artifactId = "dagger";
  version = "2.60.1";
  srcHash = "sha256-w2bo0FhDDDCJiYEVqljYome8sst4OVgjlSZ3jU45wZw=";
  pomHash = "sha256-SAhj6sHtRZRUdzaS1XwkuVkczJhD+6yMenBDt7WJk6E=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "DaggerTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import dagger.Component;

    public class DaggerTest {
        @Test
        public void testComponentAnnotation() {
            assertTrue(Component.class.isAnnotation());
        }
    }
  '';
}
