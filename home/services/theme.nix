{
  lib,
  pkgs,
  ...
}: let
  hyprctl = "${pkgs.hyprland}/bin/hyprctl";
in {
  services.darkman = {
    enable = true;
    settings.usegeoclue = true;
    scripts = {
      dconf = ''${lib.getExe pkgs.dconf} write /org/gnome/desktop/interface/color-scheme "'prefer-$1'"'';
      hyprland = ''
        if [ "$1" != "light" ] && [ "$1" != "dark" ]; then
          echo "argument must be 'dark' or 'light'"
          exit 1
        fi

        ${hyprctl} eval "hl.config({
          general = { col = { active_border = ''${1}_active_border, inactive_border = ''${1}_inactive_border } },
          group = {
            col = { border_active = ''${1}active_border, border_inactive = ''${1}inactive_border },
            groupbar = {
              text_color = ''${1}text_color,
              text_color_inactive = ''${1}text_color_inactive,
              col = { active = ''${1}group_active, inactive = ''${1}group_inactive },
            },
          },
        })"
      '';
    };
  };

  systemd.user.services.darkman.Unit.After = ["graphical-session.target"];
}
