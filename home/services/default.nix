{
  pkgs,
  mylib,
  ...
}: {
  imports = mylib.scanPaths ./.;

  home.packages = [pkgs.playerctl];

  services = {
    udiskie.enable = true;
    syncthing.enable = true;
    playerctld.enable = true;
    kdeconnect = {
      enable = true;
      indicator = true;
    };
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
