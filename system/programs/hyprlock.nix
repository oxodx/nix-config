{pkgs, ...}: {
  environment.systemPackages = [
    (pkgs.symlinkJoin {
      name = "hyprlock";
      paths = [pkgs.hyprlock];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram "$out/bin/hyprlock" --add-flags "--config ${./hyprlock.conf}"
      '';
    })
  ];
}
