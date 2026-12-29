{
  pkgs,
  mylib,
  config,
  ...
}: {
  imports = mylib.scanPaths ./.;

  home.packages = with pkgs; [
    colmena
    pgcli
    sqlite
    visidata
    minicom
    python313Packages.huggingface-hub
    yt-dlp
    git-trim
    gitleaks
    nil
    alejandra
    nixd
    statix
    deadnix
    nixfmt
    terraform-ls
    jsonnet
    jsonnet-language-server
    taplo
    yaml-language-server
    actionlint
    hadolint
    docker-language-server
    actionlint
    dockerfile-language-server
    marksman
    pandoc
    hugo
    sqlfluff
    buf
  ];

  home.sessionVariables = {
    LESSHISTFILE = "${config.xdg.cacheHome}/less/history";
    LESSKEY = "${config.xdg.configHome}/less/lesskey";
    WINEPREFIX = "${config.xdg.dataHome}/wine";
    XAUTHORITY = "$XDG_RUNTIME_DIR/Xauthority";
    EDITOR = "nvim";
    DIRENV_LOG_FORMAT = "";
    NIX_AUTO_RUN = "1";
  };
}
