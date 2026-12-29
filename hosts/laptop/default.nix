{
  lib,
  pkgs,
  mylib,
  config,
  ...
}: {
  imports = mylib.scanPaths ./.;

  networking.hostName = "nixos";

  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
  services.mullvad-vpn.enable = true;
  services.mullvad-vpn.gui.enable = true;
  environment.systemPackages = with pkgs; [
    tor-browser
    packwiz
    lazygit
    fastfetch
    glow
    wl-clipboard
    wget
    unzip
  ];
}
