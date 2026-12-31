{
  lib,
  pkgs,
  ...
}: {
  environment.systemPackages = [
    (pkgs.symlinkJoin {
      name = "kitty";
      buildInputs = [pkgs.makeWrapper];
      paths = [pkgs.kitty];
      postBuild = let
        configFile = pkgs.writeText "config" ''
          font_family JetBrains Mono Nerd Font
          font_size 13
          hide_window_decorations yes
          shell ${lib.getExe pkgs.zsh}
          shell_integration no-rc
          include ${pkgs.kitty-themes}/share/kitty-themes/themes/tokyo_night_night.conf
        '';
      in ''
        wrapProgram $out/bin/kitty \
            --append-flags "--config ${configFile}"
      '';
    })
  ];
}
