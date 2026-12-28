{pkgs, ...}: {
  imports = [
    ./bat.nix
    ./btop.nix
    ./git.nix
  ];

  home.packages = with pkgs; [
    zip
    unzip
    unrar
    chafa
    libnotify
    sshfs
    dust
    duf
    fd
    file
    jaq
    ripgrep
    ripdrag
  ];

  programs = {
    eza.enable = true;
    ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "*" = {
          addKeysToAgent = "no";
          certificateFile = [];
          checkHostIP = true;
          compression = false;
          controlMaster = "no";
          controlPath = "~/.ssh/master-%r@%n:%p";
          controlPersist = "no";
          dynamicForwards = [];
          extraOptions = {};
          forwardAgent = false;
          forwardX11 = false;
          forwardX11Trusted = false;
          hashKnownHosts = false;
          identitiesOnly = false;
          identityAgent = [];
          identityFile = [];
          localForwards = [];
          remoteForwards = [];
          sendEnv = [];
          serverAliveCountMax = 3;
          serverAliveInterval = 0;
          setEnv = {};
          userKnownHostsFile = "~/.ssh/known_hosts";
        };
      };
    };
  };
}
