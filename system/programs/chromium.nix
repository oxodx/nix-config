{pkgs, ...}: {
  environment.systemPackages = [
    (pkgs.chromium.override {
      commandLineArgs = "--enable-features=TouchpadOverscrollHistoryNavigation";
    })
  ];
}
