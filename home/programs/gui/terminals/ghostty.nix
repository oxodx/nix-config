{
  lib,
  config,
  ...
}: {
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      font-family = "JetBrains Mono Nerd Font";
      font-size = lib.mkDefault 13;
      theme = "TokyoNight";
      command = "${lib.getExe config.programs.zsh.package}";
    };
  };
}
