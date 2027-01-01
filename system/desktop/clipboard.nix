{
  lib,
  pkgs,
  ...
}: {
  systemd.user.services.wl-clip-persist = {
    description = "Keep clipboard data after the source app closes";
    wantedBy = ["graphical-session.target"];
    partOf = ["graphical-session.target"];
    after = ["graphical-session.target"];
    unitConfig.ConditionEnvironment = "WAYLAND_DISPLAY";
    serviceConfig = {
      ExecStart = "${lib.getExe pkgs.wl-clip-persist} --clipboard regular";
      Restart = "on-failure";
    };
  };
}
