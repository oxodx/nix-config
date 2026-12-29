{
  pkgs,
  mylib,
  ...
}: {
  imports = mylib.scanPaths ./.;

  home.packages = with pkgs; [
    pulsemixer
    pwvucontrol
    crosspipe
    amberol
    loupe
    celluloid
    stremio-linux-shell
    transmission_4-gtk
  ];

  programs.mpv = {
    enable = true;
    scripts = [pkgs.mpvScripts.mpris];
    config = {
      save-position-on-quit = true;
    };
  };
}
