{
  pkgs,
  mylib,
  ...
}: {
  imports = mylib.scanPaths ./.;

  programs = {
    dconf.enable = true;
    gpu-screen-recorder.enable = true;
    kdeconnect.enable = true;
    seahorse.enable = true;
  };

  environment.systemPackages = [pkgs.gpu-screen-recorder];
}
