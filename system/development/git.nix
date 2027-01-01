{
  lib,
  pkgs,
  config,
  ...
}: let
  identities = import ../../secrets/identities.nix;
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
      signingKey = "92F65E9A4CDB4C56B450F7120BF6995E21C9866D";
    };
    commit.gpgSign = true;
    tag.gpgSign = true;
    gpg = {
      format = "openpgp";
      openpgp.program = lib.getExe' pkgs.gnupg "gpg";
      ssh.allowedSignersFile = "${config.xdg.configHome}/git/allowed_signers";
    };
    pager = lib.genAttrs ["blame" "diff" "log" "show"] (_: lib.getExe pkgs.delta);
    interactive.diffFilter = "${lib.getExe pkgs.delta} --color-only";
    merge = {
      conflictstyle = "diff3";
      mergiraf = {
        name = "mergiraf";
        driver = "${lib.getExe pkgs.mergiraf} merge --git %O %A %B -s %S -x %X -y %Y -p %P -l %L";
      };
    };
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
    delta = {
      detect-dark-light = "auto";
      hyperlinks = true;
      line-numbers = true;
      map-styles = "bold purple => syntax magenta, bold cyan => syntax blue";
      navigate = true;
      side-by-side = true;
    };
  };
in {
  environment.systemPackages = [pkgs.git pkgs.delta pkgs.mergiraf];
  environment.sessionVariables.DELTA_PAGER = "less -R";
  xdg.configFile = {
    "git/config".text = lib.generators.toGitINI settings;
    "git/allowed_signers".text = ''
      ${settings.user.email} namespaces="git" ${identities.oxod-laptop}
    '';
    "git/attributes".text = "* merge=mergiraf\n";
    "git/ignore".text = ''
      *~
      *.swp
      *result*
      .direnv
      .worktree
      node_modules
    '';
  };
}
