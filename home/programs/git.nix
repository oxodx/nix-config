{
  lib,
  pkgs,
  config,
  ...
}: let
  cfg = config.programs.git;
  identities = import ../../secrets/identities.nix;
  signerKeys = [identities.oxod-laptop];
in {
  home.packages = [pkgs.gh];

  home.sessionVariables.DELTA_PAGER = "less -R";

  programs.gpg.enable = true;
  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-curses;
  };

  programs.git = {
    enable = true;
    ignores = [
      "*~"
      "*.swp"
      "*result*"
      ".direnv"
      ".worktree"
      "node_modules"
    ];
    signing = {
      key = "92F65E9A4CDB4C56B450F7120BF6995E21C9866D";
      signByDefault = true;
      format = "openpgp";
    };
    settings = {
      alias = let
        log = "log --show-notes='*' --abbrev-commit --pretty=format:'%Cred%h %Cgreen(%aD)%Creset -%C(bold red)%d%Creset %s %C(bold blue)<%an>% %Creset' --graph";
      in {
        a = "add --patch";
        ad = "add";
        b = "branch";
        ba = "branch -a";
        bd = "branch --delete";
        bdd = "branch -D";
        c = "commit";
        ca = "commit --amend";
        cm = "commit --message";
        co = "checkout";
        cb = "checkout -b";
        pc = "checkout --patch";
        cl = "clone";
        d = "diff";
        ds = "diff --staged";
        h = "show";
        h1 = "show HEAD^";
        h2 = "show HEAD^^";
        h3 = "show HEAD^^^";
        h4 = "show HEAD^^^^";
        h5 = "show HEAD^^^^^";
        p = "push";
        pf = "push --force-with-lease";
        pl = "pull";
        l = log;
        lp = "${log} --patch";
        la = "${log} --all";
        r = "rebase";
        ra = "rebase --abort";
        rc = "rebase --continue";
        ri = "rebase --interactive";
        rs = "reset";
        rsh = "reset --hard";
        s = "status --short --branch";
        ss = "status";
        st = "stash";
        stc = "stash clear";
        sth = "stash show --patch";
        stl = "stash list";
        stp = "stash pop";
        forgor = "commit --amend --no-edit";
        oops = "checkout --";
      };
      user = {
        email = "git@oxod.nl";
        name = "oxod";
      };
      gpg.ssh.allowedSignersFile = config.home.homeDirectory + "/" + config.xdg.configFile."git/allowed_signers".target;
      pull.rebase = true;
      push.autoSetupRemote = true;
      rebase = {
        autoSquash = true;
        autoStash = true;
        updateRefs = true;
      };
      rerere.enabled = true;
      fetch.prune = true;
      fetch.fsckObjects = true;
      receive.fsckObjects = true;
      transfer.fsckObjects = true;
      diff.colorMoved = "default";
    };
  };

  programs.mergiraf = {
    enable = true;
    enableGitIntegration = true;
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      detect-dark-light = "auto";
      hyperlinks = true;
      line-numbers = true;
      map-styles = "bold purple => syntax magenta, bold cyan => syntax blue";
      navigate = true;
      side-by-side = true;
    };
  };

  xdg.configFile."git/allowed_signers".text =
    lib.concatMapStrings (key: ''${cfg.settings.user.email} namespaces="git" ${key}'')
    signerKeys;
}
