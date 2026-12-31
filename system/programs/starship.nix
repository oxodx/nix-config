{pkgs, ...}: let
  configFile = (pkgs.formats.toml {}).generate "starship.toml" {
    "$schema" = "https://starship.rs/config-schema.json";
    command_timeout = 1000;
    character = {
      success_symbol = "[›](bold green)";
      error_symbol = "[›](bold red)";
    };
    git_status = {
      deleted = "✗";
      modified = "✶";
      staged = "✓";
      stashed = "≡";
    };
    nix_shell = {
      symbol = " ";
      heuristic = true;
    };
    aws.disabled = true;
    gcloud.disabled = true;
    kubernetes = {
      symbol = "⛵";
      disabled = false;
    };
    os.disabled = false;
  };
in {
  environment.systemPackages = [
    (pkgs.symlinkJoin {
      name = "starship";
      paths = [pkgs.starship];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram "$out/bin/starship" \
          --set-default STARSHIP_CONFIG ${configFile} \
          --run 'export STARSHIP_CACHE="''${STARSHIP_CACHE:-''${XDG_CACHE_HOME:-$HOME/.cache}/starship}"'
      '';
    })
  ];
}
