{
  self,
  pkgs,
  mylib,
  ...
}: {
  imports = mylib.scanPaths ./.;

  networking = {
    nameservers = ["9.9.9.9#dns.quad9.net"];

    networkmanager = {
      enable = true;
      dns = "systemd-resolved";
      wifi.powersave = false;
      plugins = [
        pkgs.networkmanager-openvpn
      ];
    };
  };

  services = {
    openssh = {
      enable = true;
      settings.UseDns = true;
      knownHosts = let
        ids = import "${self}/secrets/identities.nix";
      in {
        laptop.publicKey = ids.laptop;
      };
    };

    resolved = {
      enable = true;
      settings.Resolve.DNSOverTLS = "opportunistic";
    };
  };

  systemd.services.NetworkManager-wait-online.serviceConfig.ExecStart = [
    ""
    "${pkgs.networkmanager}/bin/nm-online -q"
  ];
}
