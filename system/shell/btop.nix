{pkgs, ...}: {
  environment.systemPackages = [
    (pkgs.symlinkJoin {
      name = "btop";
      paths = [pkgs.btop];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = let
        configFile = pkgs.writeText "btop.conf" ''
          color_theme = "catppuccin_mocha"
        '';
        themes = pkgs.linkFarm "btop-themes" {
          "catppuccin_latte.theme" = pkgs.fetchurl {
            url = "https://raw.githubusercontent.com/catppuccin/btop/7109eac2884e9ca1dae431c0d7b8bc2a7ce54e54/themes/catppuccin_latte.theme";
            hash = "sha256-Dp/4A4USHAri+QgIM/dJFQyLSR6KlWtMc7aYlFgmHr0=";
          };
          "catppuccin_mocha.theme" = pkgs.fetchurl {
            url = "https://raw.githubusercontent.com/catppuccin/btop/7109eac2884e9ca1dae431c0d7b8bc2a7ce54e54/themes/catppuccin_mocha.theme";
            hash = "sha256-KnXUnp2sAolP7XOpNhX2g8m26josrqfTycPIBifS90Y=";
          };
        };
      in ''
        wrapProgram "$out/bin/btop" --add-flags "--config ${configFile} --themes-dir ${themes}"
      '';
    })
  ];
}
