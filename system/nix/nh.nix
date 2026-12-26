{lib, ...}: {
  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      extraArgs = "--keep-since 30d";
    };
  };

  environment.variables.NH_FLAKE = lib.mkDefault "/home/oxod/dev/nix-config";
}
