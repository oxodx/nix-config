{self, ...}: {
  services.openssh = {
    enable = true;
    settings.UseDns = true;
    knownHosts = let
      ids = import "${self}/secrets/identities.nix";
    in {
      laptop.publicKey = ids.laptop;
    };
  };
}
