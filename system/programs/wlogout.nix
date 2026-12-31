{pkgs, ...}: let
  style = pkgs.writeText "wlogout.css" ''
    * {
      background: none;
    }
    window {
      background-color: rgba(0, 0, 0, .5);
    }
    button {
      background: rgba(0, 0, 0, .05);
      border-radius: 8px;
      box-shadow: inset 0 0 0 1px rgba(255, 255, 255, .1), 0 0 rgba(0, 0, 0, .5);
      margin: 1rem;
      background-repeat: no-repeat;
      background-position: center;
      background-size: 25%;
    }
    button:focus, button:active, button:hover {
      background-color: rgba(255, 255, 255, 0.2);
      outline-style: none;
    }
  '';
in {
  environment.systemPackages = [
    (pkgs.symlinkJoin {
      name = "wlogout";
      paths = [pkgs.wlogout];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram "$out/bin/wlogout" --add-flags "--css ${style}"
      '';
    })
  ];
}
