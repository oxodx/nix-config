{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    age
    gh
    git
    git-trim
    gitleaks
    minicom
    rclone
    ripgrep
    sops
    visidata
  ];
}
