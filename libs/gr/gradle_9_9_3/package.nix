{
  gradle-packages,
  jdk25_headless,
}:
(gradle-packages.mkGradle {
  version = "9.9.3";
  hash = "sha256-TyE1t0HycqzIjBaKUiAqCmP87uDNYe51PaeWlM0rHks=";
  defaultJava = jdk25_headless;
}).wrapped
