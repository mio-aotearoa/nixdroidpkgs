{
  imports = [
    ./caiman.nix
    ../gos_komodo_high_emission_frequency.nix
  ];
  config = {
    device = "komodo";
    replaceArtwork = false;
    # launcherVariant = "los";
    bundleLimboTensor = true;
    bundleDroidVM = true;
    enableUnprotectedKvm = true;
  };
}
