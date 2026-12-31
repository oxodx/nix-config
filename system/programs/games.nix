{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    dolphin-emu
    gamescope
    mangohud
    prismlauncher
    lutris
  ];

  programs = {
    gamescope = {
      enable = true;
      enableWsi = true;
      capSysNice = true;
      args = ["--rt" "--expose-wayland"];
    };

    steam = {
      enable = true;
      extraCompatPackages = [pkgs.proton-ge-bin];
      gamescopeSession.enable = true;
    };
  };
}
