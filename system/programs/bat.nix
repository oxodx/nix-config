{
  pkgs,
  lib,
  ...
}: {
  environment.systemPackages = [
    (pkgs.symlinkJoin {
      name = "bat";
      paths = [pkgs.bat];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = let
        configFile = pkgs.writeText "bat-config" ''
          --pager='less -FR'
          --theme-dark=OneHalfDark
          --theme-light=OneHalfLight
          --map-syntax='*/ghostty/config.ghostty:Ghostty Config'
        '';
        cache = pkgs.runCommand "bat-syntax-cache" {} ''
          mkdir -p syntaxes "$out"
          ln -s ${pkgs.ghostty}/share/bat/syntaxes/ghostty.sublime-syntax syntaxes/
          ${lib.getExe pkgs.bat} cache --build --source . --target "$out"
        '';
      in ''
        wrapProgram "$out/bin/bat" \
          --set-default BAT_CONFIG_PATH ${configFile} \
          --set-default BAT_CACHE_PATH ${cache}
      '';
    })
  ];
}
