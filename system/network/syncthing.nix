{pkgs, ...}: {
  networking.firewall = {
    allowedUDPPorts = [
      22000
      21027
    ];

    allowedTCPPorts = [
      22000
    ];
  };

  environment.systemPackages = [pkgs.syncthing];

  systemd.user.services.syncthing = {
    description = "Syncthing - Open Source Continuous File Synchronization";
    documentation = ["man:syncthing(1)"];
    after = ["network.target"];
    wantedBy = ["default.target"];
    enableDefaultPath = false;
    unitConfig.ConditionUser = "oxod";
    startLimitBurst = 4;
    startLimitIntervalSec = 60;
    serviceConfig = {
      ExecStart = "${pkgs.syncthing}/bin/syncthing serve --no-browser --no-restart --no-upgrade --gui-address=127.0.0.1:8384";
      Restart = "on-failure";
      RestartForceExitStatus = [3 4];
      SuccessExitStatus = [3 4];
      LockPersonality = true;
      MemoryDenyWriteExecute = true;
      NoNewPrivileges = true;
      PrivateUsers = true;
      RestrictNamespaces = true;
      SystemCallArchitectures = "native";
      SystemCallFilter = "@system-service";
    };
  };
}
