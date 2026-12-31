{pkgs, ...}: {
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
