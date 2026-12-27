{
  lib,
  pkgs,
  config,
  ...
}:
{
  environment.etc."xdg/hypr/variables.lua".text = ''
    cursorName = "Bibeta-Modern-Classic-Hyprcursor"
    cursorSize = "16"

    rounding = 10
    roundingPower = 2.5

    gapsIn = 4
    gapsOut = 8

    mod = "SUPER"

    darkActiveBorder = "rgba(88888888)"
    darkInactiveBorder = "rgba(00000088)"
    darkTextColor = "rgb(000000)"
    darkTextColorInactive = "rgba(ffffff66)"
    darkGroupActiveColor = "rgba(ffffff66)"
    darkGroupInactiveColor = "rgba(00000066)"
    lightActiveBorder="rgb(000000)"
    lightInactiveBorder="rgba(00000000)"
    lightTextColor="rgb(ffffff)"
    lightTextColorInactive="rgba(00000066)"
    lightGroupActive="rgba(00000066)"
    lightGroupInactive="rgba(ffffff66)"

    bellSound = "${pkgs.kdePackages.ocean-sound-theme}/share/sounds/ocean/stereo/bell.oga"

    screencopyPerms = {"${config.programs.hyprland.portalPackage}/libexec/.xdg-desktop-portal-hyprland-wrapped", "${lib.getExe pkgs.grim}", "${lib.getExe pkgs.wl-screenrec}"}
  '';
}
