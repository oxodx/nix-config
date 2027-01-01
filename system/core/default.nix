{
  lib,
  mylib,
  ...
}: {
  imports = mylib.scanPaths ./.;

  documentation.dev.enable = true;
  services.dbus.implementation = "broker";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    supportedLocales = [
      "en_US.UTF-8/UTF-8"
      "nl_NL.UTF-8/UTF-8"
    ];
  };

  system.stateVersion = lib.mkDefault "26.11";
  time.timeZone = lib.mkDefault "Europe/Amsterdam";
}
