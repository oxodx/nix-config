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
    git-trim
    gitleaks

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
    dockerfile-language-server
    marksman
    pandoc
    hugo
    sqlfluff
    buf

    cmake
    (cmake-language-server.override {
      # The formatter wheel declares its distribution as cmakelang.
      cmake-format = cmake-format.overrideAttrs {pname = "cmakelang";};
    })
    gnumake
    checkmake
    gcc
    gdb
    clang-tools
    lldb

    uv
    (python313.withPackages (
      ps:
        with ps; [
          ty
          ruff
          jupyter
          ipython
          pandas
          numpy
          requests
          pyquery
          pyyaml
          toml
          protobuf
        ]
    ))

    rustc
    rust-analyzer
    cargo
    rustfmt
    clippy

    go
    gomodifytags
    iferr
    impl
    gopls
    delve

    jdk25
    gradle
    maven
    spring-boot-cli
    jdt-language-server

    stylua
    lua-language-server
    bash-language-server
    shellcheck
    shfmt

    nodejs_24
    pnpm
    typescript
    typescript-language-server
    bun
    vscode-langservers-extracted
    tailwindcss-language-server
    emmet-ls
    proselint
    prettier

    ripgrep
    age
    sops
    rclone
  ];

  programs = {
    zoxide = {
      enable = true;
      enableBashIntegration = config.programs.bash.enable;
      enableFishIntegration = config.programs.fish.enable;
      enableZshIntegration = config.programs.zsh.enable;
      options = ["--cmd cd"];
    };
    yt-dlp = {
      enable = true;
      settings = {
        audio-quality = 0;
        embed-chapters = true;
        embed-metadata = true;
        embed-subs = true;
        embed-thumbnail = true;
        remux-video = "aac>m4a/mov>mp4/mkv";
        sponsorblock-mark = "sponsor";
        sub-langs = "all";
      };
    };
  };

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
