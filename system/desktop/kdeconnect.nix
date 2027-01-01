{config, ...}: let
  inherit (config.programs.kdeconnect) package;
  session = "graphical-session.target";
in {
  programs.kdeconnect.enable = true;

  systemd.user.services = {
    kdeconnect = {
      description = "Adds communication between your desktop and your smartphone";
      after = [session];
      partOf = [session];
      wantedBy = [session];
      serviceConfig = {
        ExecStart = "${package}/bin/kdeconnectd";
        Restart = "on-abort";
      };
    };
    kdeconnect-indicator = {
      description = "kdeconnect-indicator";
      after = [session "tray.target"];
      partOf = [session];
      requires = ["tray.target"];
      wantedBy = [session];
      serviceConfig = {
        ExecStart = "${package}/bin/kdeconnect-indicator";
        Restart = "on-abort";
      };
    };
  };
}
