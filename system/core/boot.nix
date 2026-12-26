{
  lib,
  pkgs,
  config,
  ...
}: {
  boot = {
    initrd.supportedFilesystems = ["ext4"];

    kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

    consoleLogLevel = 3;
    kernelParams = [
      "systemd.show_status=auto"
      "rd.udev.log_level=3"
      "plymouth.use-simpledrm"
    ];

    loader = {
      efi.canTouchEfiVariables = false;
      systemd-boot.enable = true;
    };

    plymouth.enable = true;
  };

  environment.systemPackages = [config.boot.kernelPackages.cpupower];
}
