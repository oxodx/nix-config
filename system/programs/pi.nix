{pkgs, ...}: {
  environment.systemPackages = [
    (pkgs.symlinkJoin {
      name = "pi-coding-agent";
      paths = [pkgs.pi-coding-agent];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram "$out/bin/pi" --set-default PI_TELEMETRY 0
      '';
    })
  ];
}
