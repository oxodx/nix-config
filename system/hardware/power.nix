{config, ...}: {
  environment.systemPackages = [config.boot.kernelPackages.cpupower];

  services = {
    logind.settings.Login.HandlePowerKey = "suspend";

    power-profiles-daemon.enable = true;

    upower.enable = true;

    udev.extraRules = ''
      # Enable PCI runtime power management on all devices.
      ACTION=="add", SUBSYSTEM=="pci", ATTR{power/control}="auto"
    '';
  };
}
