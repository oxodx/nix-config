{
  systemd.user.targets.tray = {
    description = "Desktop tray";
    requires = ["graphical-session-pre.target"];
  };

  home.retiredFiles =
    [
      ".zshenv"
      ".config/zsh/.zshenv"
      ".config/zsh/.zprofile"
      ".config/zsh/.zshrc"
      ".config/environment.d/10-home-manager.conf"
      ".config/fontconfig/conf.d/10-hm-fonts.conf"
      ".config/fontconfig/conf.d/10-hm-rendering.conf"
      ".config/fontconfig/conf.d/52-hm-default-fonts.conf"
      ".config/gammastep/config.ini"
      ".config/hypr/hypridle.conf"
      ".config/hypr/hyprpaper.conf"
      ".config/udiskie/config.yml"
      ".config/mozilla/firefox/oxod/.keep"
      ".gnupg/gpg-agent.conf"
      ".mozilla/native-messaging-hosts"
      ".config/dconf/.keep"
      ".local/cache/.keep"
      ".local/state/.keep"
      ".config/systemd/user/tray.target"
      ".config/systemd/user/gpg-agent.service"
      ".config/systemd/user/gpg-agent.socket"
      ".config/systemd/user/sockets.target.wants/gpg-agent.socket"
    ]
    ++ map (unit: ".config/systemd/user/${unit}.service") [
      "gammastep"
      "hypridle"
      "hyprpaper"
      "kdeconnect"
      "kdeconnect-indicator"
      "playerctld"
      "polkit-gnome-authentication-agent-1"
      "quickshell"
      "syncthing"
      "udiskie"
      "vicinae"
    ]
    ++ map (unit: ".config/systemd/user/graphical-session.target.wants/${unit}.service") [
      "gammastep"
      "hypridle"
      "hyprpaper"
      "kdeconnect"
      "kdeconnect-indicator"
      "polkit-gnome-authentication-agent-1"
      "quickshell"
      "udiskie"
      "vicinae"
    ]
    ++ map (unit: ".config/systemd/user/default.target.wants/${unit}.service") ["playerctld" "syncthing"];
}
