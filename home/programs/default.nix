{pkgs, ...}: {
  imports = [
    ./wayland
    ./browsers/chromium.nix
    ./browsers/firefox.nix
    ./media.nix
    ./gtk.nix
    ./office.nix
    ./games.nix
    ./zeditor.nix
  ];

  home.packages = with pkgs; [
    halloy
    signal-desktop
    telegram-desktop
    element-desktop
    gnome-calculator
    gnome-control-center
    overskride
    resources
    wineWow64Packages.wayland
  ];

  programs.vicinae = {
    enable = true;
    systemd.enable = true;
  };
}
