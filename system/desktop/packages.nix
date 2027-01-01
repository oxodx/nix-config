{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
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
    grim
    slurp
  ];
}
