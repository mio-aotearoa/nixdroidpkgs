{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "io.grpc";
  artifactId = "grpc-context";
  version = "1.27.2";
  srcHash = "sha256-1DODyIDCGwhMJUnsNgLeA8neGdOKRRpOd53ICkOPZWk=";
  pomHash = "sha256-DyErFOvYNMvtm9iGml1snBeY7OtRLH/MKNqJ9vik7dg=";
  testClass = "GrpcContextTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import io.grpc.Context;

    public class GrpcContextTest {
        @Test
        public void testContextValue() {
            Context.Key<String> key = Context.key("test-key");
            Context context = Context.ROOT.withValue(key, "value");
            Context previous = context.attach();
            try {
                assertEquals("value", key.get());
            } finally {
                context.detach(previous);
            }
            assertNull(key.get());
        }
    }
  '';
}
