{
  pkgs,
  config,
  ...
}: {
  catppuccin.yazi.enable = config.programs.yazi.enable;

  home.packages = [pkgs.exiftool];

  programs.yazi = {
    enable = true;
    package = pkgs.yazi.override {
      optionalDeps = with pkgs; [
        fd
        ripgrep
        fzf
        zoxide
        jq
      ];
    };
    enableBashIntegration = config.programs.bash.enable;
    enableFishIntegration = config.programs.fish.enable;
    enableZshIntegration = config.programs.zsh.enable;
    shellWrapperName = "y";
    settings = {
      manager = {
        show_hidden = false;
        show_symlink = true;
        sort_by = "natural";
        sort_dir_first = true;
        sort_translit = true;
        linemode = "size_and_mtime";
      };
    };
    keymap = import ./keymap.nix;
  };

  xdg.desktopEntries = {
    yazi = {
      name = "Yazi";
      noDisplay = true;
    };
  };
}
