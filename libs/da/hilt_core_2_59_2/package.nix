{
  maven_source_jar_common,
  dagger_2_59_2,
  jsr305_3_0_2,
  jakarta_inject_api_2_0_1,
  javax_inject_1,
}:
let
  classpath = [
    "${dagger_2_59_2}/dagger-2.59.2.jar"
    "${jsr305_3_0_2}/jsr305-3.0.2.jar"
    "${jakarta_inject_api_2_0_1}/jakarta.inject-api-2.0.1.jar"
    "${javax_inject_1}/javax.inject-1.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.google.dagger";
  artifactId = "hilt-core";
  version = "2.59.2";
  srcHash = "sha256-KXXmv74GRhdBgFYCnJEI1UiEpX7AuLLtn6SiIQl99k8=";
  pomHash = "sha256-WwduOpKmalkhfwtEdBgJ6niGybVvv5djf10BM2yIEuc=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "HiltCoreTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import dagger.hilt.InstallIn;

    public class HiltCoreTest {
        @Test
        public void testInstallInAnnotation() {
            assertTrue(InstallIn.class.isAnnotation());
        }
    }
  '';
}
