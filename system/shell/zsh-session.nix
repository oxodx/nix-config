{
  lib,
  pkgs,
  ...
}: {
  environment.systemPackages = [pkgs.nix-zsh-completions];
  programs.zoxide = {
    enable = true;
    flags = ["--cmd" "cd"];
  };
  programs.zsh = {
    promptInit = "";
    shellInit = ''export ZDOTDIR="$XDG_CONFIG_HOME/zsh"'';
    histFile = ''"$XDG_DATA_HOME/zsh_history"'';
    histSize = 10000;
    setOptions = [
      "AUTO_CD"
      "HIST_FCNTL_LOCK"
      "HIST_EXPIRE_DUPS_FIRST"
      "HIST_IGNORE_DUPS"
      "HIST_IGNORE_SPACE"
      "SHARE_HISTORY"
      "NO_APPEND_HISTORY"
      "NO_EXTENDED_HISTORY"
      "NO_HIST_FIND_NO_DUPS"
      "NO_HIST_IGNORE_ALL_DUPS"
      "NO_HIST_SAVE_NO_DUPS"
    ];
    interactiveShellInit = lib.mkBefore ''
      autoload -U history-search-end
      zle -N history-beginning-search-backward-end history-search-end
      zle -N history-beginning-search-forward-end history-search-end
      bindkey "^[OA" history-beginning-search-backward-end
      bindkey "^[OB" history-beginning-search-forward-end
      bindkey "^[[1;5C" forward-word
      bindkey "^[[1;5D" backward-word
      bindkey "^[[3;5~" forward-kill-word
      bindkey "^H" backward-kill-word
      bindkey "^[[OH" beginning-of-line
      bindkey "^[[OF" end-of-line
      autoload -z edit-command-line
      zle -N edit-command-line
      bindkey "^e" edit-command-line
      zstyle ':completion:*' completer _complete _ignored _approximate
      zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
      zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
      zstyle ':completion:*' menu select
      zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
      zstyle ':completion:*' verbose true
      zstyle ':completion:*' use-cache on
      zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/zsh/.zcompcache"
      _comp_options+=(globdots)

      _nix() {
        local input=("''${(Q)words[@]}")
        local -a suggestions suggestions_display
        local tpe suggestion description
        local ifs_bk="$IFS"
        IFS=$'\t'
        NIX_GET_COMPLETIONS=$((CURRENT - 1)) "$input[@]" 2>/dev/null | {read tpe; while IFS=$'\t' read -r suggestion description; do
          suggestions+=("$suggestion")
          if [ -n "$description" ]; then
            suggestions_display+=("$suggestion -- $description")
          else
            suggestions_display+=("$suggestion")
          fi
        done}
        IFS="$ifs_bk"
        local -a args
        if [[ "$tpe" == filenames ]]; then
          args+=('-f')
        elif [[ "$tpe" == attrs ]]; then
          args+=('-S' "" '-Q')
        fi
        compadd -J nix "''${args[@]}" -d suggestions_display -a suggestions
      }

      function precmd {
        if ! builtin zle; then
          print -n "\e]133;D\e\\"
        fi
      }

      function preexec {
        print -n "\e]133;C\e\\"
      }

      alias -g eza='eza --icons --git'
      if [[ "$TERM" != "dumb" && "$TERM" != "linux" ]]; then
        eval "$(starship init zsh)"
      fi
      if [[ -r "$GHOSTTY_RESOURCES_DIR"/shell-integration/zsh/ghostty-integration ]]; then
        source "$GHOSTTY_RESOURCES_DIR"/shell-integration/zsh/ghostty-integration
      fi
      if [[ -n "$KITTY_INSTALLATION_DIR" ]]; then
        export KITTY_SHELL_INTEGRATION="no-rc"
        autoload -Uz -- "$KITTY_INSTALLATION_DIR"/shell-integration/zsh/kitty-integration
        kitty-integration
        unfunction kitty-integration
      fi
      function y() {
        local tmp cwd
        tmp=$(mktemp -t 'yazi-cwd.XXXXXX') || return
        command yazi "$@" --cwd-file="$tmp"
        if cwd=$(<"$tmp") && [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
          builtin cd -- "$cwd"
        fi
        rm -f -- "$tmp"
      }
      export zlong_ignore_cmds="$EDITOR fg journalctl less man ssh y yazi"
      source "$XDG_CONFIG_HOME/zsh/zlong_alert.zsh"
    '';

    shellAliases = {
      cat = "bat";
      grep = "grep --color";
      ip = "ip --color";
      l = "eza -l";
      la = "eza -la";
      md = "mkdir -p";
      us = "systemctl --user";
      rs = "sudo systemctl";
    };
  };

  xdg.configFile."zsh/zlong_alert.zsh".source = let
    zlong_alert = pkgs.fetchFromGitHub {
      owner = "kevinywlui";
      repo = "zlong_alert.zsh";
      rev = "8df5b6808bba4bf896f6765cca28b5705a048bad";
      hash = "sha256-liwaOzv70igaJy9bEom2ntu/x64BitjLxvuMUcgajVw=";
    };
  in "${zlong_alert}/zlong_alert.zsh";
}
