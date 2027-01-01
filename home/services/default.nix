{mylib, ...}: {
  imports = mylib.scanPaths ./.;

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
}
