{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.reactivestreams";
  artifactId = "reactive-streams";
  version = "1.0.3";
  srcHash = "sha256-1bQHCiLJscpbm1qmaEZrzKOR2+XV/oMRwwB2XBYh/ro=";
  release = "9";
  pomHash = "sha256-zO1GcXX0JXgz9ssHUQ/5ezx1oG4aWNiCo515hT1RxgI=";
  testClass = "ReactiveStreamsTest";
  testSource = ''
        import org.junit.Test;
        import static org.junit.Assert.*;
        import org.reactivestreams.Processor;
    import org.reactivestreams.Publisher;
    import org.reactivestreams.Subscriber;
    import org.reactivestreams.Subscription;

        public class ReactiveStreamsTest {
            @Test
            public void testInterfacesDefined() {
                            assertTrue(Publisher.class.isInterface());
                assertTrue(Subscriber.class.isInterface());
                assertTrue(Subscription.class.isInterface());
                assertTrue(Processor.class.isInterface());
            }
        }
  '';
}
