{
  lib,
  config,
  ...
}: {
  programs.zed-editor = {
    enable = true;
    mutableUserSettings = true;
    userSettings = {
      languages = {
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
          hard_tabs = false;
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
      terminal.shell.with_arguments.program = lib.getExe config.programs.zsh.package;
      auto_signature_help = true;
      autosave = "on_focus_change";
      code_lens = "on";
      completion_menu_item_kind = "symbol";
    };
  };
}
