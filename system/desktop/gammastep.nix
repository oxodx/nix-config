{
  lib,
  pkgs,
  ...
}: let
  settings = pkgs.writeText "gammastep-config.ini" ''
    [general]
    adjustment-method=wayland
    location-provider=geoclue2
    temp-day=5500
    temp-night=3700
  '';
in {
  environment.systemPackages = [pkgs.gammastep];

  systemd.user.services.gammastep = {
    description = "Gammastep colour temperature adjuster";
    documentation = ["https://gitlab.com/chinstrap/gammastep/"];
    after = ["graphical-session.target" "tray.target" "geoclue-agent.service"];
    partOf = ["graphical-session.target"];
    requires = ["tray.target"];
    wants = ["geoclue-agent.service"];
    wantedBy = ["graphical-session.target"];
    enableDefaultPath = false;
    serviceConfig = {
      ExecStart = "${lib.getExe' pkgs.gammastep "gammastep-indicator"} -c${settings} -v";
      Restart = "on-failure";
      RestartSec = 3;
    };
  };
}
