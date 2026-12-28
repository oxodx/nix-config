{config, ...}: {
  programs.quickshell = {
    enable = true;
    systemd.enable = true;
  };

  xdg.configFile."quickshell".source =
    config.lib.file.mkOutOfStoreSymlink
    "${config.home.homeDirectory}/dev/nix-config/home/services/quickshell";

  systemd.user.services.quickshell.Unit.PartOf = [config.programs.quickshell.systemd.target];
}
