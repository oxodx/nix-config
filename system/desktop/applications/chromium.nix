{pkgs, ...}: {
  xdg.configFile."chromium/External Extensions/cjpalhdlnbpafiamejdnhcphjbkeiagm.json".text = builtins.toJSON {
    external_update_url = "https://clients2.google.com/service/update2/crx";
  };
  environment.systemPackages = [
    (pkgs.chromium.override {
      commandLineArgs = "--enable-features=TouchpadOverscrollHistoryNavigation";
    })
  ];
}
