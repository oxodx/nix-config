{
  lib,
  pkgs,
  ...
}: {
  services.playerctld.enable = true;
  systemd.user.services.playerctld.serviceConfig = {
    Type = lib.mkForce "dbus";
    BusName = "org.mpris.MediaPlayer2.playerctld";
  };

  environment.systemPackages = with pkgs; [
    pulsemixer
    pwvucontrol
    crosspipe
    amberol
    loupe
    celluloid
    stremio-linux-shell
    ffmpeg-full
    viu
    imagemagick
    graphviz
  ];
}
