{mylib, ...}: {
  imports = mylib.scanPaths ./.;

  programs.vicinae.enable = true;
}
