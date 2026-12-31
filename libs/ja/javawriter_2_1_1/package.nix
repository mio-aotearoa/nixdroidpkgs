{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "com.squareup";
  artifactId = "javawriter";
  version = "2.1.1";
  srcHash = "sha256-9XZGIGxZCMaTQgIse1zLwV2/YFzoBCHaO5avn4YzHig=";
  pomHash = "sha256-1H/GRjJMIsZvKw4OdDyFDd6aUZkMU5JedQHZYPLo34Q=";
  testClass = "JavaWriterTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.squareup.javawriter.JavaWriter;
    import java.io.StringWriter;

    public class JavaWriterTest {
        @Test
        public void testWriteClass() throws Exception {
            StringWriter out = new StringWriter();
            JavaWriter writer = new JavaWriter(out);
            writer.emitPackage("com.example");
            writer.beginType("com.example.Foo", "class", java.util.EnumSet.of(javax.lang.model.element.Modifier.PUBLIC));
            writer.endType();
            writer.close();
            assertTrue(out.toString().contains("class Foo"));
        }
    }
  '';
}
