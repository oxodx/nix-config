{
  config,
  lib,
  pkgs,
  ...
}: {
  environment.systemPackages = [pkgs.quickshell];
  xdg.configFile.quickshell.source = "${config.users.users.oxod.home}/dev/nix-config/system/desktop/quickshell";

  systemd.user.services.quickshell = {
    description = "quickshell";
    documentation = ["https://quickshell.outfoxxed.me/docs/"];
    after = ["graphical-session.target"];
    partOf = ["graphical-session.target"];
    wantedBy = ["graphical-session.target"];
    enableDefaultPath = false;
    serviceConfig = {
      ExecStart = lib.getExe pkgs.quickshell;
      Restart = "on-failure";
    };
  };
}
