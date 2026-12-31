{
  ant_1_10_15,
  javax_servlet_api_3_1_0,
  spotbugs_annotations_4_10_2,
  jsr305_3_0_2,
  fetchurl,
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
  version = "2.3.35";
  srcHash = "sha256-wVP5BMo5Uh1wDgfaGsBe6iXLkAIa0utibIUZsjDr+q8=";
  pomHash = "sha256-9v34gyNIF3mHkOzZJPwNBcDD4gFRyf28cBlKXcG/NjY=";
  # The published sources jar omits the pre-Java-9/16 implementations of the
  # multi-release helper classes; take them from the matching upstream tag.
  extraSourceFiles = {
    "freemarker/core/_Java16Impl.java" = fetchurl {
      url = "https://raw.githubusercontent.com/apache/freemarker/v2.3.35/freemarker-core/src/main/java/freemarker/core/_Java16Impl.java";
      hash = "sha256-HsvAFDAVZdfZDOTjNYXy522QV2LElbsA89QscgxSjRM=";
    };
    "freemarker/core/_Java9Impl.java" = fetchurl {
      url = "https://raw.githubusercontent.com/apache/freemarker/v2.3.35/freemarker-core/src/main/java/freemarker/core/_Java9Impl.java";
      hash = "sha256-5jvcjAIjXP1MBugpEyUk5XnBmHPALdPMU0TRN4LxzYQ=";
    };
  };
  inherit classpath;
  testClasspath = classpath;
  # Optional integrations need extra dependencies; keep the core plus ant/xml/servlet support.
  sourceExcludes = [
    "freemarker/ext/jython/*"
    "freemarker/ext/jdom/*"
    "freemarker/ext/jsp/*"
    "freemarker/ext/jakarta/*"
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
            Configuration cfg = new Configuration(Configuration.VERSION_2_3_35);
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
