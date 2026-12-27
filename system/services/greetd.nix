{pkgs, ...}: {
  services.greetd = let
    session = {
      command = "${pkgs.kdePackages.plasma-workspace}/bin/startplasma-wayland";
      user = "oxod";
    };
  in {
    enable = true;
    restart = false;
    settings = {
      terminal.vt = 1;
      default_session = session;
      initial_session = session;
    };
  };
}
