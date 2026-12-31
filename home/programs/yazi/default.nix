{
  pkgs,
  config,
  ...
}: {
  catppuccin.yazi.enable = false;

  home.packages = [pkgs.exiftool];

  programs.yazi = {
    enable = true;
    package = null;
    enableBashIntegration = config.programs.bash.enable;
    enableFishIntegration = config.programs.fish.enable;
    enableZshIntegration = config.programs.zsh.enable;
    shellWrapperName = "y";
  };

  xdg.desktopEntries = {
    yazi = {
      name = "Yazi";
      noDisplay = true;
    };
  };
}
