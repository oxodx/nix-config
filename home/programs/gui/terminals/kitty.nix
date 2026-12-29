{
  lib,
  config,
  ...
}: {
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrains Mono Nerd Font";
      size = lib.mkDefault 13;
    };
    settings = {
      hide_window_decorations = "yes";
      theme = "TokyoNight";
      shell = "${lib.getExe config.programs.zsh.package}";
    };
  };
}
