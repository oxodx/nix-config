{
  config,
  lib,
  pkgs,
  ...
}: let
  lock = "${pkgs.systemd}/bin/loginctl lock-session";
  dpms = action: "hyprctl dispatch 'hl.dsp.dpms({action = \"${action}\"})'";
  timeout = 300;
  settings = pkgs.writeText "hypridle.conf" ''
    general {
      after_sleep_cmd=${dpms "enable"}
      before_sleep_cmd=${lock}
      lock_cmd=pgrep hyprlock || hyprlock
    }

    listener {
      on-resume=idle-brightness high
      on-timeout=idle-brightness low
      timeout=${toString (timeout - 10)}
    }

    listener {
      on-resume=${dpms "enable"}
      on-timeout=${dpms "disable"}
      timeout=${toString timeout}
    }

    listener {
      on-timeout=${lock}
      timeout=${toString (timeout + 10)}
    }
  '';
in {
  services.hypridle.enable = true;

  systemd.user.services.hypridle = {
    # Use the session PATH for the configured Hyprlock wrapper and idle-brightness.
    path = lib.mkForce [];
    serviceConfig = {
      ExecStart = [
        ""
        "${lib.getExe config.services.hypridle.package} --config ${settings}"
      ];
      Restart = "always";
      RestartSec = 10;
    };
  };
}
