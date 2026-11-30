{ fetchFromGitHub }:
let
  version = "99.0.4+1404";
in
{
  inherit version;

  src = fetchFromGitHub {
    owner = "jade-on-mesh";
    repo = "meshcore-open-tak";
    # latest-build is a moving tag; pin the release commit for reproducibility.
    rev = "acfe9411c62102d8df8ef327cec76eda9b878c18";
    hash = "sha256-mLpbQXbClqWNhCQ94VwLEpK6t/uonaWqMPC7e2vF8K4=";
  };

  # Shared with the iOS package so platform builds carry the same downstream
  # channel-resend behavior and source revision.
  patches = [ ./resend-channel-messages.patch ];
}
