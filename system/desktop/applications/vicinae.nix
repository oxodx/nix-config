{
  lib,
  pkgs,
  ...
}: {
  environment.systemPackages = [pkgs.vicinae];
  programs.firefox.nativeMessagingHosts.packages = [
    (pkgs.writeTextDir "lib/mozilla/native-messaging-hosts/com.vicinae.vicinae.json" (builtins.toJSON {
      name = "com.vicinae.vicinae";
      description = "Vicinae Native Messaging Host";
      path = "${pkgs.vicinae}/libexec/vicinae/vicinae-browser-link";
      type = "stdio";
      allowed_extensions = ["firefox@vicinae.com"];
    }))
  ];
  systemd.user.services.vicinae = {
    description = "Vicinae server daemon";
    documentation = ["https://docs.vicinae.com"];
    after = ["graphical-session.target"];
    partOf = ["graphical-session.target"];
    wantedBy = ["graphical-session.target"];
    enableDefaultPath = false;
    serviceConfig = {
      Type = "simple";
      ExecStart = "${lib.getExe' pkgs.vicinae "vicinae"} server";
      Restart = "always";
      RestartSec = 5;
      KillMode = "process";
    };
  };
}
