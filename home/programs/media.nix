{
  self,
  pkgs,
  inputs,
  ...
}: {
  home.packages = with pkgs; [
    pulsemixer
    pwvucontrol
    crosspipe
    amberol
    kopuz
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
