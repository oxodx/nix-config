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
}
