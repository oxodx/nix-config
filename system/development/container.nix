{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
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
}
