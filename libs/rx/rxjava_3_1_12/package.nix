{
  maven_source_jar_common,
  reactive_streams_1_0_4,
}:
let
  classpath = [ "${reactive_streams_1_0_4}/reactive-streams-1.0.4.jar" ];
in
maven_source_jar_common {
  groupId = "io.reactivex.rxjava3";
  artifactId = "rxjava";
  version = "3.1.12";
  srcHash = "sha256-lljGWfiuH71h2BvRwmVyjTeprSGwSs5bs96sbzOHvSs=";
  pomHash = "sha256-chJrr7gKEse1WFJNCRkj5pYSODxHQay34Aw1ybBUazQ=";
  inherit classpath;
  testClasspath = classpath;
  testClass = "RxJavaTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import io.reactivex.rxjava3.core.Observable;

    public class RxJavaTest {
        @Test
        public void testObservable() {
            assertEquals("a", Observable.just("a").blockingSingle());
        }
    }
  '';
}
