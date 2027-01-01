{lib, ...}: let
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
  host = name: options: ''
    Host ${name}
    ${lib.concatStringsSep "\n" (lib.mapAttrsToList (key: value: "  ${key} ${
        if builtins.isBool value
        then
          (
            if value
            then "yes"
            else "no"
          )
        else toString value
      }")
      options)}
  '';
in {
  home.file.".ssh/config".text = (
    host "github.com" settings."github.com"
    + host "192.168.*" settings."192.168.*"
    + host "*" settings."*"
  );
}
