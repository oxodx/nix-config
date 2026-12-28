{pkgs, ...}: {
  imports = [
    ./bat.nix
    ./btop.nix
    ./git.nix
    ./xdg.nix
    ./yazi.nix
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
    deadnix
    nixfmt
    alejandra
    statix
    nixd
  ];

  programs = {
    eza.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableZshIntegration = true;
    };
    skim = {
      enable = true;
      enableZshIntegration = true;
      defaultCommand = "rg --files --hidden --no-messages -g '!result' -g '!result-*'";
      fileWidgetCommand = "rg --files --hidden --no-messages -g '!result' -g '!result-*'";
      defaultOptions = ["--color=16,info:8"];
      changeDirWidgetCommand = "fd --type d --hidden --exclude result --exclude 'result-*'";
      changeDirWidgetOptions = ["--preview 'eza --icons --git --color always -T -L 3 {} | head -200'" "--exact"];
    };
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
