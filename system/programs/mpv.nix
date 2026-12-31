{pkgs, ...}: {
  environment.systemPackages = [
    (pkgs.mpv.override {
      scripts = [pkgs.mpvScripts.mpris];
      extraMakeWrapperArgs = ["--add-flags" "--save-position-on-quit=yes"];
    })
  ];
}
