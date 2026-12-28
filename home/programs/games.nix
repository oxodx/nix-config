{pkgs, ...}: {
  home.packages = with pkgs; [
    gamescope
    prismlauncher
    lutris
  ];
}
