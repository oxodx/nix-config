{
  programs.zsh.initContent = ''
    if [[ "$TERM" != "dumb" && "$TERM" != "linux" ]]; then
      eval "$(starship init zsh)"
    fi
  '';
}
