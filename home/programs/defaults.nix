{pkgs, ...}: {
  imports = [];

  home.packages = with pkgs; [
    halloy
    signal-desktop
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
