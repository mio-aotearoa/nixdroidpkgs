{
  gradle-packages,
  jdk25_headless,
}:
(gradle-packages.mkGradle {
  version = "9.9.2";
  hash = "sha256-lx/NcVDKS6BIUsCyyg0tCrlGjhSwNHPqsZUogJkUx2s=";
  defaultJava = jdk25_headless;
}).wrapped
