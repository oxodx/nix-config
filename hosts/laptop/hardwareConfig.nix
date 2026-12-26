{
  lib,
  config,
  modulesPath,
  ...
}: {
  imports = [(modulesPath + "/installer/scan/not-detected.nix")];

  boot.initrd.availableKernelModules = ["nvme" "xhci_pci" "usbhid" "atkbd" "i8042"];
  boot.initrd.kernelModules = [];
  boot.initrd.luks.devices.root.device = "/dev/disk/by-uuid/89783cdd-c13e-4275-9519-8e44f92810d6";
  boot.kernelModules = ["kvm-amd"];
  boot.extraModulePackages = [];

  fileSystems = {
    "/" = {
      device = "/dev/mapper/root";
      fsType = "btrfs";
      options = ["subvol=@nixos" "compress=zstd:3"];
    };
    "/home" = {
      device = "/dev/mapper/root";
      fsType = "btrfs";
      options = ["subvol=@home" "compress=zstd:3"];
    };
    "/boot" = {
      device = "/dev/disk/by-uuid/2257-EEFD";
      fsType = "vfat";
      options = ["umask=0077"];
    };
  };

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
