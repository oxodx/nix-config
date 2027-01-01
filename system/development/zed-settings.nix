{
  lib,
  pkgs,
  inputs,
  ...
}: let
  prettierLanguages = lib.genAttrs [
    "CSS"
    "HTML"
    "JavaScript"
    "JSON"
    "JSONC"
    "Markdown"
    "SCSS"
    "TSX"
    "TypeScript"
    "Vue.js"
    "YAML"
  ] (_: {formatter = "prettier";});
  prettierCliLanguages = lib.genAttrs ["JSON5" "MDX"] (_: {
    formatter.external = {
      command = lib.getExe pkgs.prettier;
      arguments = ["--stdin-filepath" "{buffer_path}"];
    };
  });
  useServer = name: {language_servers = [name];};
  settings = (pkgs.formats.json {}).generate "zed-user-settings.json" {
    theme = {
      dark = "Catppuccin Mocha";
      light = "Catppuccin Mocha";
    };
    auto_install_extensions = lib.genAttrs [
      "c3"
      "d"
      "dockerfile"
      "groovy"
      "haskell"
      "html"
      "java"
      "json5"
      "lua"
      "marksman"
      "mdx"
      "nix"
      "odin"
      "php"
      "qml"
      "racket"
      "scss"
      "templ"
      "toml"
      "vue"
      "zig"
    ] (_: true);
    tab_size = 2;
    hard_tabs = false;
    format_on_save = "on";
    formatter = "language_server";
    languages = lib.recursiveUpdate (prettierLanguages // prettierCliLanguages) {
      C = useServer "clangd";
      "C++" = useServer "clangd";
      C3 = useServer "c3";
      D = useServer "serve-d";
      Groovy = useServer "groovy";
      Haskell = useServer "hls";
      Java = useServer "jdtls";
      JavaScript = useServer "typescript-language-server";
      Lua = useServer "lua-language-server";
      Markdown = useServer "marksman";
      Nix =
        useServer "nixd"
        // {
          formatter.external.command = lib.getExe pkgs.alejandra;
        };
      Odin = useServer "ols";
      PHP = useServer "intelephense";
      QML = useServer "qmljs";
      Racket = useServer "racket-lsp";
      Templ = useServer "templ";
      TSX = useServer "typescript-language-server";
      TypeScript = useServer "typescript-language-server";
      Zig = useServer "zls";
      Python = {
        formatter.language_server.name = "ruff";
        language_servers = [
          "ty"
          "ruff"
          "!basedpyright"
          "!pyrefly"
          "!pyright"
          "!pylsp"
        ];
      };
      Rust = {
        formatter.language_server.name = "rust-analyzer";
        language_servers = [
          "rust-analyzer"
          "!rustc"
        ];
      };
      Go = {
        formatter.language_server.name = "gopls";
        language_servers = [
          "gopls"
          "!goimports"
        ];
      };
    };
    lsp = {
      gopls.settings = {
        analyses = {
          unusedparams = false;
          ST1003 = false;
          ST1000 = false;
        };
        staticcheck = true;
      };
      hls.settings.haskell = {
        formattingProvider = "fourmolu";
        plugin.semanticTokens.globalOn = false;
      };
      intelephense.settings.files.maxSize = 5000000;
      lua-language-server.settings.Lua = {
        format.enable = true;
        runtime.version = "LuaJIT";
        diagnostics.globals = ["vim"];
        workspace.checkThirdParty = false;
        telemetry.enable = false;
      };
      nixd.settings.formatting.command = [(lib.getExe pkgs.alejandra)];
      ols.initialization_options = {
        enable_snippets = true;
        enable_procedure_snippet = true;
      };
      rust-analyzer.initialization_options.cargo.allFeatures = true;
      typescript-language-server = {
        binary = {
          path = lib.getExe pkgs.typescript-language-server;
          arguments = ["--stdio"];
        };
        settings.completions.completeFunctionCalls = true;
      };
      zls.settings = {
        enable_build_on_save = true;
        build_on_save_step = "install";
        warn_style = false;
        enable_snippets = true;
      };
    };
    terminal.shell.program = lib.getExe pkgs.zsh;
    auto_signature_help = true;
    autosave = "on_focus_change";
    code_lens = "on";
    completion_menu_item_kind = "symbol";
    completions.lsp_fetch_timeout_ms = 2000;
    diagnostics.inline.enabled = true;
    document_folding_ranges = "off";
    inlay_hints.enabled = true;
    minimap.show = "auto";
    relative_line_numbers = "enabled";
    semantic_tokens = "combined";
    soft_wrap = "editor_width";
    vertical_scroll_margin = 5.0;
    which_key.enabled = true;
    indent_guides = {
      background_coloring = "indent_aware";
      coloring = "indent_aware";
    };
    search.regex = true;
    use_smartcase_search = true;
    prettier.allowed = true;
    tabs = {
      file_icons = true;
      git_status = true;
    };
    title_bar = {
      show_branch_status_icon = true;
      show_menus = false;
      show_user_menu = true;
    };
    git.inline_blame.show_commit_summary = true;
    helix_mode = true;
    vim = {
      use_smartcase_find = true;
      toggle_relative_line_numbers = true;
    };
    ui_font_size = lib.mkDefault 16.0;
    buffer_font_size = lib.mkDefault 14.0;
    agent_ui_font_size = lib.mkDefault 16.0;
    agent_buffer_font_size = lib.mkDefault 15.0;
    auto_update = false;
    cli_default_open_behavior = "existing_window";
    agent.play_sound_when_agent_done = "when_hidden";
    agent_servers = {
      opencode = {
        type = "registry";
        env = import ./opencode/environment.nix;
      };
      codex-acp.type = "registry";
    };
    edit_predictions.allow_data_collection = "no";
    telemetry = {
      diagnostics = false;
      metrics = false;
    };
  };
  merge = pkgs.writeShellScript "merge-zed-settings" ''
    set -euo pipefail
    umask 077
    file="''${XDG_CONFIG_HOME:-$HOME/.config}/zed/settings.json"
    mkdir -p -- "$(dirname -- "$file")"
    [[ ! -L "$file" ]] || exit 1
    current=$(mktemp "''${file}.old.XXXXXX")
    result=$(mktemp "''${file}.new.XXXXXX")
    trap 'rm -f -- "$current" "$result"' EXIT
    if [[ -e "$file" ]]; then
      cp -p -- "$file" "$current"
      ${lib.getExe (pkgs.python3Packages.toPythonApplication pkgs.python3Packages.json5)} --as-json "$current" \
        | ${lib.getExe pkgs.jq} --slurpfile managed ${settings} '. * $managed[0]' > "$result"
      cmp -s -- "$file" "$current" || exit 1
      if cmp -s -- "$file" "$result"; then exit 0; fi
      chmod --reference="$file" "$result"
      mv -T -- "$result" "$file"
    else
      cp -- ${settings} "$result"
      ln -- "$result" "$file"
    fi
  '';
  catppuccin = inputs.catppuccin.packages.${pkgs.stdenv.hostPlatform.system}.zed;
in {
  xdg.configFile."zed/themes/catppuccin.json".source = "${catppuccin}/catppuccin-mauve.json";
  systemd.user.services.zed-settings = {
    description = "Merge managed settings into the writable Zed profile";
    wantedBy = ["graphical-session.target"];
    before = ["graphical-session.target"];
    unitConfig.ConditionUser = "oxod";
    path = [pkgs.coreutils pkgs.diffutils];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = merge;
    };
  };
}
