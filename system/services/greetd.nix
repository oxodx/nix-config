{
  lib,
  config,
  ...
}:
{
  services.greetd =
    let
      session = {
        command = "${lib.getExe config.programs.uwsm.package} start hyprland.desktop";
        user = "oxod";
      };
    in
    {
      enable = true;
      restart = false;
      settings = {
        terminal.vt = 1;
        default_session = session;
        initial_session = session;
      };
    };
}
