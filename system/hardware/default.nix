{
  imports = [
    ./bluetooth.nix
    ./brightness.nix
    ./graphics.nix
  ];

  services.fwupd.enable = true;
}
