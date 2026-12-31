{
  ant_1_10_15,
  javax_servlet_api_3_1_0,
  spotbugs_annotations_4_10_2,
  jsr305_3_0_2,
  maven_source_jar_common,
}:
let
  classpath = [
    "${spotbugs_annotations_4_10_2}/spotbugs-annotations-4.10.2.jar"
    "${jsr305_3_0_2}/jsr305-3.0.2.jar"
    "${ant_1_10_15}/share/ant/lib/ant.jar"
    "${javax_servlet_api_3_1_0}/javax.servlet-api-3.1.0.jar"
  ];
in
maven_source_jar_common {
  groupId = "org.freemarker";
  artifactId = "freemarker";
  version = "2.3.32";
  srcHash = "sha256-kqCOtzdOJTOyYNcAzMxQulc71jy/7Wsr+tUnx0rD5wg=";
  pomHash = "sha256-B6B+Lq8JdgIrVAVnx99iJxK5oDk6bF9tIOb/FXkiKgE=";
  inherit classpath;
  testClasspath = classpath;
  # Optional integrations need extra dependencies; keep the core plus ant/xml/servlet support.
  sourceExcludes = [
    "freemarker/ext/jython/*"
    "freemarker/ext/jdom/*"
    "freemarker/ext/jsp/*"
    "freemarker/ext/rhino/*"
    "freemarker/ext/xml/*"
    "freemarker/ext/ant/*"
    "freemarker/ext/servlet/*"
    "freemarker/ext/dom/SunInternalXalanXPathSupport.java"
    "freemarker/ext/dom/JaxenXPathSupport.java"
    "freemarker/ext/dom/XalanXPathSupport.java"
    "freemarker/log/_AvalonLoggerFactory.java"
    "freemarker/log/_CommonsLoggingLoggerFactory.java"
    "freemarker/log/CommonsLoggingLoggerFactory.java"
    "freemarker/log/_Log4jLoggerFactory.java"
    "freemarker/log/_Log4jOverSLF4JTester.java"
    "freemarker/log/_SLF4JLoggerFactory.java"
    "freemarker/log/SLF4JLoggerFactory.java"
    "freemarker/template/utility/JythonRuntime.java"
    "freemarker/ext/ant/UnlinkedJythonOperationsImpl.java"
    "freemarker/ext/beans/JRebelClassChangeNotifier.java"
  ];
  testClass = "FreemarkerTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import java.io.StringWriter;
    import freemarker.template.Configuration;
    import freemarker.template.Template;

    public class FreemarkerTest {
        @Test
        public void testTemplateRender() throws Exception {
            Configuration cfg = new Configuration(Configuration.VERSION_2_3_32);
            Template template = new Template("hello", "Hello ''${name}!", cfg);
            java.util.Map<String, String> model = new java.util.HashMap<>();
            model.put("name", "World");
            StringWriter out = new StringWriter();
            template.process(model, out);
            assertEquals("Hello World!", out.toString());
        }
    }
  '';
}
