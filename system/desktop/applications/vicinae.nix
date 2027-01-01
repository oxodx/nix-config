{
  lib,
  pkgs,
  ...
}: {
  systemd.user.services.vicinae = {
    description = "Vicinae server daemon";
    documentation = ["https://docs.vicinae.com"];
    after = ["graphical-session.target"];
    partOf = ["graphical-session.target"];
    wantedBy = ["graphical-session.target"];
    enableDefaultPath = false;
    serviceConfig = {
      Type = "simple";
      ExecStart = "${lib.getExe' pkgs.vicinae "vicinae"} server";
      Restart = "always";
      RestartSec = 5;
      KillMode = "process";
    };
  };
}
