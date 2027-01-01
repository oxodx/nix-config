{
  config,
  lib,
  pkgs,
  ...
}: let
  profileRoot = "${config.xdg.configHome}/mozilla/firefox";
  home = config.users.users.oxod.home;
in {
  programs.firefox = {
    enable = true;
    package = pkgs.firefox.override {appDataDir = profileRoot;};
  };
  home.directories = ["${lib.removePrefix "${home}/" profileRoot}/oxod"];
  xdg.configFile."mozilla/firefox/profiles.ini".text = ''
    [General]
    StartWithLastProfile=1
    Version=2

    [Profile0]
    Default=1
    IsRelative=1
    Name=oxod
    Path=oxod
  '';
}
