{ lib, ... }: {
  imports = [ ./variables.nix ];

  environment.pathsToLink = [ "/share/icons" ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  environment.variables.NIXOS_OZONE_WL = "1";

  environment.etc =
    let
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
      }) lua
    );
}
