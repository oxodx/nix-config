{inputs, ...}: {
  imports = [inputs.catppuccin.homeModules.catppuccin];

  home = {
    username = "oxod";
    homeDirectory = "/home/oxod";
    stateVersion = "26.11";
  };

  manual = {
    html.enable = false;
    json.enable = false;
    manpages.enable = false;
  };

  programs.home-manager.enable = true;
}
