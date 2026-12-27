{ pkgs, ... }: {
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
}
