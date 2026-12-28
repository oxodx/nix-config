{pkgs, ...}: {
  home.packages = with pkgs; [
    gamescope
    mangohud
    prismlauncher
    lutris
  ];
}
