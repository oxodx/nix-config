{
  pkgs,
  lib,
  ...
}: let
  env = import ./environment.nix;
in {
  environment.systemPackages = [
    (pkgs.symlinkJoin {
      name = "opencode";
      paths = [pkgs.opencode];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram "$out/bin/opencode" \
          --set-default OPENCODE_CONFIG_CONTENT ${lib.escapeShellArg env.OPENCODE_CONFIG_CONTENT} \
          --set-default OPENCODE_DISABLE_AUTOUPDATE ${env.OPENCODE_DISABLE_AUTOUPDATE}
      '';
    })
  ];
}
