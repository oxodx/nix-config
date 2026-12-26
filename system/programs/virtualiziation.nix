{pkgs, ...}: {
  environment.systemPackages = [pkgs.virt-manager];

  virtualisation.docker.enable = true;
  virtualisation.libvirtd.enable = true;
}
