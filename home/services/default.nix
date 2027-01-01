{mylib, ...}: {
  imports = mylib.scanPaths ./.;

  services = {
    syncthing.enable = true;
    gammastep = {
      enable = true;
      tray = true;
      provider = "geoclue2";
      enableVerboseLogging = true;
      settings.general.adjustment-method = "wayland";
    };
    hyprpaper = {
      enable = true;
      importantPrefixes = ["monitor"];
      settings.splash = false;
    };
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
}
