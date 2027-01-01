{config, ...}: {
  xdg.configFile."quickshell".source =
    config.lib.file.mkOutOfStoreSymlink
    "${config.home.homeDirectory}/dev/nix-config/home/services/quickshell";
}
