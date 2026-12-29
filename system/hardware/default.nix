{mylib, ...}: {
  imports = mylib.scanPaths ./.;

  services.fwupd.enable = true;
}
