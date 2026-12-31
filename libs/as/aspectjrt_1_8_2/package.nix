{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.aspectj";
  artifactId = "aspectjrt";
  version = "1.8.2";
  srcHash = "sha256-gT40aRx9OPXYxVWnsE4v95F/vJn0YhmE6h56Dop8Huw=";
  pomHash = "sha256-ulJhofByYMPYAWYj/dJ9ZiuZNCZqddT1fxZb+6+a8ag=";
  testClass = "AspectJrtTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.aspectj.lang.JoinPoint;

    public class AspectJrtTest {
        @Test
        public void testJoinPointInterface() {
                        assertTrue(JoinPoint.class.isInterface());
        }
    }
  '';
}
