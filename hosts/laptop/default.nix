{
  lib,
  pkgs,
  config,
  ...
}: {
  imports = [
    ./hardwareConfig.nix
    ./hyprland.nix
  ];

  networking.hostName = "nixos";

  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
  programs.direnv.enable = true;
  services.mullvad-vpn.enable = true;
  services.mullvad-vpn.gui.enable = true;
  environment.systemPackages = with pkgs; [
    pi-coding-agent
    codex
    tor-browser
    kdePackages.konsole
    quickshell
    wineWow64Packages.stable
    packwiz
    neovim
    nano
    lazygit
    nodejs
    rustc
    cargo
    gcc
    (lib.lowPrio clang)
    lua-language-server
    luaPackages.luacheck
    shfmt
    stylua
    fastfetch
    glow
    wl-clipboard
    wget
    unzip
  ];
}
