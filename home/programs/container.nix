{pkgs, ...}: {
  home.packages = with pkgs; [
    podman-compose
    dive
    skopeo
    kubectl
    kustomize
    kubeconform
    kubectx
    kubie
    kubectl-view-secret
    kubectl-node-shell
    kubepug
    kubectl-cnpg
    istioctl
    kubernetes-helm
    fluxcd
  ];

  programs.k9s.enable = true;
  catppuccin.k9s.transparent = true;
  programs.kubeswitch = {
    enable = true;
    enableZshIntegration = true;
  };
}
