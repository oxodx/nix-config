{
  lib,
  pkgs,
  ...
}: let
  settings = (pkgs.formats.yaml {}).generate "udiskie-config.yml" {
    program_options = {
      automount = true;
      notify = true;
      tray = "auto";
    };
  };
in {
  systemd.user.services.udiskie = {
    description = "udiskie mount daemon";
    after = ["graphical-session.target" "tray.target"];
    partOf = ["graphical-session.target"];
    requires = ["tray.target"];
    wantedBy = ["graphical-session.target"];
    serviceConfig.ExecStart = "${lib.getExe' pkgs.udiskie "udiskie"} --config=${settings}";
  };
}
