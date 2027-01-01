{
  lib,
  pkgs,
  ...
}: let
  settings = pkgs.writeText "hyprpaper.conf" "splash=false\n";
in {
  systemd.user.services.hyprpaper = {
    description = "hyprpaper";
    wantedBy = ["graphical-session.target"];
    partOf = ["graphical-session.target"];
    after = ["graphical-session.target"];
    enableDefaultPath = false;
    unitConfig.ConditionEnvironment = "WAYLAND_DISPLAY";
    serviceConfig = {
      ExecStart = "${lib.getExe pkgs.hyprpaper} --config ${settings}";
      Restart = "always";
      RestartSec = 10;
    };
  };
}
