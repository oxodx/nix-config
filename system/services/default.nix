{mylib, ...}: {
  imports = mylib.scanPaths ./.;

  hardware.brillo.enable = true;

  services.dbus.implementation = "broker";

  # Keep browser profiles on disk: PSD failed to sync the Firefox profile.
  services.psd.enable = false;
}
