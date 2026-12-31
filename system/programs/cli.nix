{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    colmena
    pgcli
    sqlite
    visidata
    minicom
    python313Packages.huggingface-hub
    git-trim
    gitleaks
    gh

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

    gnumake
    checkmake
    gcc
    gdb
    clang-tools
    lldb

    uv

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

    codex
    ctx7
    ripgrep
    age
    sops
    rclone
  ];
}
