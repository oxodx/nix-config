{pkgs, ...}: {
  environment.systemPackages = [
    (pkgs.symlinkJoin {
      name = "yt-dlp";
      paths = [pkgs.yt-dlp];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram "$out/bin/yt-dlp" --add-flag "--config-locations=${./yt-dlp.conf}"
      '';
    })
  ];
}
