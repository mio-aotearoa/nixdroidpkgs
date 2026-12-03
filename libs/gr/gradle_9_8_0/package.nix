{
  gradle-packages,
  jdk25_headless,
}:
(gradle-packages.mkGradle {
  version = "9.8.0";
  hash = "sha256-uv1c6c+uoPvM/chDmhrEL71M2cidyamIIo2KJjmljmw=";
  defaultJava = jdk25_headless;
}).wrapped
