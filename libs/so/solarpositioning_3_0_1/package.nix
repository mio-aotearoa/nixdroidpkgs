{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "net.e175.klaus";
  artifactId = "solarpositioning";
  version = "3.0.1";
  srcHash = "sha256-6mJywvrS8JK2hK86jt/1JtaiG8/vHuYxk6R3pePJ9k0=";
  release = "17";
  pomHash = "sha256-gv8JYvcvlhXEofDFdyWPnj2kq5pf9fYYDQmwcB4UprY=";
  testClass = "SolarPositioningTest";
  testSource = ''
        import org.junit.Test;
        import static org.junit.Assert.*;
        import java.time.LocalDate;
    import net.e175.klaus.solarpositioning.DeltaT;

        public class SolarPositioningTest {
            @Test
            public void testDeltaT() {
                            assertTrue(DeltaT.estimate(LocalDate.of(2000, 1, 1)) > 0);
            }
        }
  '';
}
