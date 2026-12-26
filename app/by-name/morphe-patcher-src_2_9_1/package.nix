{ fetchFromGitHub, applyPatches }:
applyPatches {
  src = fetchFromGitHub {
    owner = "MorpheApp";
    repo = "morphe-patcher";
    tag = "v2.9.1";
    hash = "sha256-ggV7gelruTRL6V2KF2AGACfQIn+2sfDvbk/0C3rFkTw=";
  };
  patches = [ ./local-build.patch ];
}
