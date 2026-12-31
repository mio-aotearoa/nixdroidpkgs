{
  jsr305_3_0_2,
  maven_source_jar_common,
}:
let
  classpath = [ "${jsr305_3_0_2}/jsr305-3.0.2.jar" ];
in
maven_source_jar_common {
  groupId = "com.github.spotbugs";
  artifactId = "spotbugs-annotations";
  version = "4.10.2";
  srcHash = "sha256-h5dNI8r/vIxuZsVndHYnJnte0GVzzulm169tI2uNZb0=";
  pomHash = "sha256-Ism65h1T8hGaaJeg0ckCfatsrsKn3CiIEof6FBb7m1w=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "SpotbugsAnnotationsTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import edu.umd.cs.findbugs.annotations.NonNull;

    public class SpotbugsAnnotationsTest {
        @Test
        public void testNonNullRetention() {
            java.lang.annotation.Retention retention = NonNull.class
                .getAnnotation(java.lang.annotation.Retention.class);
            assertNotNull(retention);
            assertEquals(java.lang.annotation.RetentionPolicy.CLASS, retention.value());
        }
    }
  '';
}
