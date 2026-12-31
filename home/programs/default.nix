{
  mylib,
  config,
  ...
}: {
  imports = mylib.scanPaths ./.;

  programs.zoxide = {
    enable = true;
    enableBashIntegration = config.programs.bash.enable;
    enableFishIntegration = config.programs.fish.enable;
    enableZshIntegration = config.programs.zsh.enable;
    options = ["--cmd cd"];
  };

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
