{
  lib,
  pkgs,
  mylib,
  ...
}: let
  configDir = pkgs.writeTextDir "ghostty/config.ghostty" ''
    command = ${lib.getExe pkgs.zsh}
    font-family = JetBrains Mono Nerd Font
    font-size = 13
    theme = TokyoNight
  '';
  ghostty = mylib.wrapper.wrapPackage {
    inherit pkgs;
    package = pkgs.ghostty;
    arguments = ["--config-file=${configDir}/ghostty/config.ghostty"];
    filesToPatch = [
      "share/applications/*.desktop"
      "share/dbus-1/services/com.mitchellh.ghostty.service"
      "share/systemd/user/app-com.mitchellh.ghostty.service"
    ];
  };
in {
  environment.systemPackages = [
    ghostty
    (pkgs.writeShellScriptBin "xdg-terminal-exec" ''
      exec ${lib.getExe' ghostty "ghostty"} "$@"
    '')
  ];
  services.dbus.packages = [ghostty];
  systemd.packages = [ghostty];
}
