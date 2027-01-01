{
  pkgs,
  lib,
  ...
}: {
  environment.systemPackages = [
    (pkgs.symlinkJoin {
      name = "zed-editor";
      paths = [pkgs.zed-editor];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram "$out/bin/zeditor" --suffix PATH : ${lib.makeBinPath (with pkgs; [
          clang-tools
          lua-language-server
          marksman
          nixd
          qt6.qtdeclarative
        ])}
      '';
    })
  ];
}
