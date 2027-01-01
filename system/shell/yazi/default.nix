{
  inputs,
  pkgs,
  ...
}: let
  catppuccin = inputs.catppuccin.packages.${pkgs.stdenv.hostPlatform.system};
  toml = pkgs.formats.toml {};
  settings = toml.generate "yazi.toml" {
    mgr = {
      show_hidden = false;
      show_symlink = true;
      sort_by = "natural";
      sort_dir_first = true;
      sort_translit = true;
      linemode = "size_and_mtime";
    };
  };
  keymap = toml.generate "keymap.toml" (import ./keymap.nix);
  theme = "${catppuccin.yazi}/mocha/catppuccin-mocha-mauve.toml";
  syntaxTheme = "${catppuccin.bat}/Catppuccin Mocha.tmTheme";
  configDir = pkgs.runCommand "yazi-config" {} ''
    mkdir -p "$out"
    ln -s ${settings} "$out/yazi.toml"
    ln -s ${keymap} "$out/keymap.toml"
    substitute ${theme} "$out/theme.toml" \
      --replace-fail '~/.config/yazi/Catppuccin-mocha.tmTheme' '${syntaxTheme}'
  '';
in {
  environment.systemPackages = [
    pkgs.exiftool
    (pkgs.symlinkJoin {
      name = "yazi";
      paths = [
        (pkgs.yazi.override {
          optionalDeps = with pkgs; [fd ripgrep fzf zoxide jq];
        })
      ];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram "$out/bin/yazi" --set-default YAZI_CONFIG_HOME ${configDir}
      '';
    })
  ];
}
