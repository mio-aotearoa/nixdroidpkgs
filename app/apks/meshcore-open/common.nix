{ fetchFromGitHub }:
let
  version = "99.0.4+1405";
in
{
  inherit version;

  src = fetchFromGitHub {
    owner = "jade-on-mesh";
    repo = "meshcore-open-tak";
    # latest-build is a moving tag; pin the release commit for reproducibility.
    rev = "e35411b8e0f249ea273043d427727362a50845ec";
    hash = "sha256-HyiEwiu2wcoVDAkv+YI3QoheRkOvzNKARqzbGjlf7XI=";
  };

  # Shared with the iOS package so platform builds carry the same downstream
  # channel-resend behavior and source revision.
  patches = [
    ./resend-channel-messages.patch
    ./manual-add-evict-oldest.patch
    ./direct-chat-hide-duplicate.patch
  ];
}
