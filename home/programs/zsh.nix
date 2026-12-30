{
  lib,
  pkgs,
  config,
  ...
}: {
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    autocd = true;
    dotDir = "${config.xdg.configHome}/zsh";
    history = {
      expireDuplicatesFirst = true;
      path = "${config.xdg.dataHome}/zsh_history";
    };
    initContent = ''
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

      ${lib.optionalString (config.services.gpg-agent.enable && config.services.gpg-agent.enableSshSupport) ''
        gnupg_path=$(ls $XDG_RUNTIME_DIR/gnupg)
        export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gnupg/$gnupg_path/S.gpg-agent.ssh"
      ''}

      export zlong_ignore_cmds="$EDITOR fg journalctl less man ssh y yazi"
      source $XDG_CONFIG_HOME/zsh/zlong_alert.zsh
    '';

    shellAliases =
      {
        grep = "grep --color";
        ip = "ip --color";
        l = "eza -l";
        la = "eza -la";
        md = "mkdir -p";
        us = "systemctl --user";
        rs = "sudo systemctl";
      }
      // lib.optionalAttrs config.programs.bat.enable {cat = "bat";};
    shellGlobalAliases = {
      eza = "eza --icons --git";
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
