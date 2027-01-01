{
  config,
  lib,
  pkgs,
  ...
}: let
  name = "Bibata-Modern-Classic";
  size = 16;
  theme = "adw-gtk3-dark";
  defaults = {
    gtk-cursor-theme-name = name;
    gtk-cursor-theme-size = size;
    gtk-font-name = "Inter 9";
    gtk-icon-theme-name = "Adwaita";
  };
  gtk3 = defaults // {gtk-theme-name = theme;};
  ini = filename: fields: pkgs.writeText filename (lib.generators.toINI {} {Settings = fields;});
  cursor = "${pkgs.bibata-cursors}/share/icons/${name}";
  cursorIndex = pkgs.writeText "cursor-index.theme" ''
    [Icon Theme]
    Name=Default
    Inherits=${name}
  '';
in {
  environment = {
    systemPackages = [pkgs.adw-gtk3 pkgs.adwaita-icon-theme pkgs.bibata-cursors];
    pathsToLink = ["/share/themes"];
    sessionVariables = {
      GTK2_RC_FILES = "${config.xdg.configHome}/gtk-2.0/gtkrc";
      XCURSOR_SIZE = toString size;
      XCURSOR_THEME = name;
    };
  };
  programs.dconf.profiles.user.databases = [{settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";}];
  home.file = {
    ".Xresources".text = ''
      Xcursor.size: ${toString size}
      Xcursor.theme: ${name}
    '';
    ".icons/${name}".source = cursor;
    ".icons/default/index.theme".source = cursorIndex;
  };
  xdg.configFile = {
    "gtk-2.0/gtkrc".text = lib.concatStrings (lib.mapAttrsToList (key: value: "${key} = ${builtins.toJSON value}\n") gtk3);
    "gtk-3.0/settings.ini".source = ini "gtk3-settings.ini" gtk3;
    "gtk-4.0/settings.ini".source = ini "gtk4-settings.ini" defaults;
  };
  xdg.dataFile = {
    "icons/${name}".source = cursor;
    "icons/default/index.theme".source = cursorIndex;
  };
}
