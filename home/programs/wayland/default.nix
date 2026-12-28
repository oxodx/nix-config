{pkgs, ...}: {
  imports = [
    ./hyprlock.nix
    ./wlogout.nix
  ];

  home.packages = with pkgs; [
    grim
    slurp
    wl-clipboard
  ];

  home.sessionVariables = {
    QT_QPA_PLATFORM = "wayland;x11";
    XDG_SESSION_TYPE = "wayland";
  };
}
