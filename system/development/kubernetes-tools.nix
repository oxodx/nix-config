{pkgs, ...}: {
  programs.kubeswitch.enable = true;
  environment.systemPackages = [pkgs.k9s];
}
