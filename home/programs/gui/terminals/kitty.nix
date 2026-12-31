{
  programs.zsh.initContent = ''
    if [[ -n "$KITTY_INSTALLATION_DIR" ]]; then
      export KITTY_SHELL_INTEGRATION="no-rc"
      autoload -Uz -- "$KITTY_INSTALLATION_DIR"/shell-integration/zsh/kitty-integration
      kitty-integration
      unfunction kitty-integration
    fi
  '';
}
