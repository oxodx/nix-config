{
  lib,
  pkgs,
  inputs,
  ...
}: let
  inherit (pkgs.stdenv.hostPlatform) system;
in {
  imports = [./variables.nix];

  environment.systemPackages = [
    inputs.self.packages.${system}.bibata-hyprcursor
    pkgs.playerctl
  ];

  environment.pathsToLink = ["/share/icons"];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  environment.variables.NIXOS_OZONE_WL = "1";

  environment.etc = let
    lua = [
      ./hyprland.lua
      ./settings.lua
      ./animations.lua
      ./binds.lua
      ./rules.lua
      ./smartgaps.lua
    ];
  in
    builtins.listToAttrs (
      map (e: {
        name = "xdg/hypr/${lib.baseNameOf e}";
        value.source = e;
      })
      lua
    );
}
