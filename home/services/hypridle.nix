{
  lib,
  pkgs,
  config,
  inputs,
  ...
}: let
  lock = "${pkgs.systemd}/bin/loginctl lock-session";
  dpms = action: ''hyprctl dispatch 'hl.dsp.dpms({action = "${action}"})''\''';
  timeout = 300;
in {
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        before_sleep_cmd = lock;
        after_sleep_cmd = dpms "enable";
        lock_cmd = "pgrep hyprlock || ${lib.getExe config.programs.hyprlock.package}";
      };
      listener = [
        {
          timeout = timeout - 10;
          on-timeout = "idle-brightness low";
          on-resume = "idle-brightness high";
        }
        {
          inherit timeout;
          on-timeout = dpms "disable";
          on-resume = dpms "enable";
        }
        {
          timeout = timeout + 10;
          on-timeout = lock;
        }
      ];
    };
  };
}
