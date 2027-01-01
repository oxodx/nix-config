{pkgs, ...}: {
  programs.seahorse.enable = true;

  services = {
    dbus.packages = with pkgs; [
      gcr_4
      gnome-settings-daemon
    ];

    gnome.gnome-keyring.enable = true;

    gvfs.enable = true;
  };
}
