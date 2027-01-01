{mylib, ...}: {
  imports = mylib.scanPaths ./.;

  programs = {
    dconf.enable = true;
    gpu-screen-recorder.enable = true;
    kdeconnect.enable = true;
  };

  # Keep browser profiles on disk: PSD failed to sync the Firefox profile.
  services.psd.enable = false;
}
