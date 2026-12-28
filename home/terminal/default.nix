{config, ...}: {
  imports = [
    ./programs
    ./ghostty.nix
    ./starship.nix
    ./zsh.nix
  ];

  programs.zoxide.enable = true;

  home.sessionVariables = {
    LESSHISTFILE = "${config.xdg.cacheHome}/less/history";
    LESSKEY = "${config.xdg.configHome}/less/lesskey";
    WINEPREFIX = "${config.xdg.dataHome}/wine";
    XAUTHORITY = "$XDG_RUNTIME_DIR/Xauthority";
    EDITOR = "nvim";
    DIRENV_LOG_FORMAT = "";
    NIX_AUTO_RUN = "1";
  };
}
