{
  lib,
  pkgs,
  mylib,
  ...
}: let
  configFile = pkgs.writeText "config" ''
    font_family JetBrains Mono Nerd Font
    font_size 13
    hide_window_decorations yes
    shell ${lib.getExe pkgs.zsh}
    shell_integration no-rc
    include ${pkgs.kitty-themes}/share/kitty-themes/themes/tokyo_night_night.conf
  '';
in {
  environment.systemPackages = [
    (mylib.wrapper.wrapPackage {
      inherit pkgs;
      package = pkgs.kitty;
      arguments = ["--config" configFile];
    })
  ];
}
