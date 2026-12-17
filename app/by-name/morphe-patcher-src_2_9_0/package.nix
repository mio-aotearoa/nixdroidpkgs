{ fetchFromGitHub, applyPatches }:
applyPatches {
  src = fetchFromGitHub {
    owner = "MorpheApp";
    repo = "morphe-patcher";
    tag = "v2.9.0";
    hash = "sha256-Ixg6cVdjDEvhmk7N8DnFHvGtxO4KcnvOPZWOHFRp3bQ=";
  };
  patches = [ ./local-build.patch ];
}
