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
  version = "2.59.2";
  srcHash = "sha256-DASbYhcfcQxmGr7VwoFAutroUy2IQVH9tGXv1DMpZlQ=";
  pomHash = "sha256-5LrffNxZ0SGD9AYwvhBC3kaIiRKnzBoGEmMgbpvtHDk=";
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
