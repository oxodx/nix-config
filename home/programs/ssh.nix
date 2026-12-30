{
  lib,
  pkgs,
  config,
  ...
}: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        ForwardAgent = false;
        AddKeysToAgent = "yes";
        Compression = true;
        ServerAliveInterval = 0;
        ServerAliveCountMax = 3;
        HashKnownHosts = false;
        UserKnownHostsFile = "~/.ssh/known_hosts";
        ControlPath = "~/.ssh/master-%r@%n:%p";
      };
      "github.com" = {
        ControlMaster = "auto";
        ControlPersist = 30;
        AddressFamily = "inet";
        HostName = "ssh.github.com";
        Port = 443;
        User = "git";
        IdentityFile = "~/.ssh/git";
        IdentitiesOnly = true;
      };
      "192.168.*" = {
        ConnectTimeout = 1;
        ConnectionAttempts = 3;
        ControlMaster = "auto";
        ControlPersist = "30m";
        ServerAliveInterval = 15;
        ForwardAgent = true;
      };
    };
  };
}
