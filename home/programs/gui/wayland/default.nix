{mylib, ...}: {
  imports = mylib.scanPaths ./.;

  home.sessionVariables = {
    QT_QPA_PLATFORM = "wayland;x11";
    XDG_SESSION_TYPE = "wayland";
  };
}
