{ pkgs, ... }: {
  imports = [
    ./fonts.nix
    ./gamemode.nix
    ./games.nix
    ./homeManager.nix
    ./virtualiziation.nix
    ./xdg.nix
    ./zsh.nix
    ./hyprland
  ];

  programs = {
    dconf.enable = true;
    gpu-screen-recorder.enable = true;
    kdeconnect.enable = true;
    seahorse.enable = true;
  };

  environment.systemPackages = [ pkgs.gpu-screen-recorder ];
}
