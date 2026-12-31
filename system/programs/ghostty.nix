{
  pkgs,
  lib,
  ...
}: let
  ghostty = pkgs.symlinkJoin {
    name = "ghostty";
    paths = [pkgs.ghostty];
    nativeBuildInputs = [pkgs.makeWrapper];
    postBuild = let
      configDir = pkgs.writeTextDir "ghostty/config.ghostty" ''
        command = ${lib.getExe pkgs.zsh}
        font-family = JetBrains Mono Nerd Font
        font-size = 13
        theme = TokyoNight
      '';
    in ''
      wrapProgram "$out/bin/ghostty" --run '
        case "''${1-}" in
          +show-config|+validate-config) export XDG_CONFIG_HOME=${configDir} ;;
          +*|--help|--version) ;;
          *) set -- --config-file=${configDir}/ghostty/config.ghostty "$@" ;;
        esac'

      for service in share/dbus-1/services/com.mitchellh.ghostty.service \
        share/systemd/user/app-com.mitchellh.ghostty.service; do
        rm "$out/$service"
        substitute "${pkgs.ghostty}/$service" "$out/$service" \
          --replace-fail '${lib.getExe pkgs.ghostty}' "$out/bin/ghostty"
      done
    '';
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
