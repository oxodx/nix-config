{
  pkgs,
  mylib,
  ...
}: {
  imports = mylib.scanPaths ./.;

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
    qrtool
    mitmproxy
    wireshark
  ];

  programs.vicinae = {
    enable = true;
    systemd.enable = true;
  };
}
