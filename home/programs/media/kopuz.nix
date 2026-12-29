{
  pkgs,
  inputs,
  ...
}: {
  home.packages = [inputs.kopuz.packages.${pkgs.stdenv.hostPlatform.system}.kopuz];

  xdg.configFile."kopuz/settings.toml".source =
    (pkgs.formats.toml {}).generate "kopuz.toml" {
      language = "en";
      cover_art_background = false;
      cover_art_blur = 40;
      theme = "catppuccin";
      log_collection_enabled = false;
      equalizer.enabled = true;
    };
}
