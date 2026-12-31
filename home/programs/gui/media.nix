{pkgs, ...}: {
  home.packages = with pkgs; [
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
