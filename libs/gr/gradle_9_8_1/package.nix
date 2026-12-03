{
  gradle-packages,
  jdk25_headless,
}:
(gradle-packages.mkGradle {
  version = "9.8.1";
  hash = "sha256-3OdvVfjiUaOh8TDrEg8ws9Jx3it2ybBynTFrWhttwB8=";
  defaultJava = jdk25_headless;
}).wrapped
