{
  maven_source_jar_common,
  dagger_2_60_1,
  jsr305_3_0_2,
  jakarta_inject_api_2_0_1,
  javax_inject_1,
}:
let
  classpath = [
    "${dagger_2_60_1}/dagger-2.60.1.jar"
    "${jsr305_3_0_2}/jsr305-3.0.2.jar"
    "${jakarta_inject_api_2_0_1}/jakarta.inject-api-2.0.1.jar"
    "${javax_inject_1}/javax.inject-1.jar"
  ];
in
maven_source_jar_common {
  groupId = "com.google.dagger";
  artifactId = "hilt-core";
  version = "2.60.1";
  srcHash = "sha256-sBhK7IrliGDzFxjpOVR0a/SNFGgJGPocM944JQXOHBE=";
  pomHash = "sha256-O3DjSSFd/CoOa2hUB2uC6qCJqYlqVDyi+g9VnZ/ibfg=";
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
