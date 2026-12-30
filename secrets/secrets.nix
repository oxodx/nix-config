let
  identities = import ./identities.nix;
in {
  "git-signing.age".publicKeys = [identities.oxod-laptop];
}
