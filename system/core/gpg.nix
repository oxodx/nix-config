{
  lib,
  pkgs,
  config,
  ...
}: let
  inherit (config.users.users.oxod) home;
  gpg = lib.getExe' pkgs.gnupg "gpg";
  signingKey = "92F65E9A4CDB4C56B450F7120BF6995E21C9866D";
  identity = lib.escapeShellArg "${home}/.ssh/laptop_ed25519";
  backup = ../../secrets/git-signing.age;
  settings = {
    no-greeting = true;
    no-emit-version = true;
    export-options = "export-minimal";
    keyid-format = "0xlong";
    with-fingerprint = true;
    list-options = "show-uid-validity";
    verify-options = "show-uid-validity show-keyserver-urls";
    personal-cipher-preferences = "AES256";
    personal-digest-preferences = "SHA512";
    default-preference-list = "SHA512 SHA384 SHA256 RIPEMD160 AES256 TWOFISH BLOWFISH ZLIB BZIP2 ZIP Uncompressed";
    cipher-algo = "AES256";
    digest-algo = "SHA512";
    cert-digest-algo = "SHA512";
    compress-algo = "ZLIB";
    disable-cipher-algo = "3DES";
    weak-digest = "SHA1";
    s2k-cipher-algo = "AES256";
    s2k-digest-algo = "SHA512";
    s2k-mode = "3";
    s2k-count = "65011712";
  };
  restore = pkgs.writeShellScript "restore-git-signing-key" ''
    set -euo pipefail
    ${gpg} --batch --import ${../../secrets/git-signing.asc}
    if ! ${gpg} --batch --list-secret-keys ${signingKey} >/dev/null 2>&1; then
      ${lib.getExe pkgs.age} --decrypt -i ${identity} ${backup} \
        | ${gpg} --batch --no-tty --import
      ${gpg} --batch --list-secret-keys ${signingKey} >/dev/null
    fi
  '';
in {
  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-curses;
  };
  home.file = {
    ".gnupg/gpg.conf".text =
      lib.concatStringsSep "\n" (lib.mapAttrsToList (key: value:
          if value == true
          then key
          else "${key} ${value}")
        settings)
      + "\n";
    ".gnupg/scdaemon.conf".text = "disable-ccid\n";
  };
  systemd.user.services.git-signing-key = {
    description = "Import or restore the Git signing key";
    wantedBy = ["graphical-session.target"];
    after = ["gpg-agent.socket"];
    wants = ["gpg-agent.socket"];
    unitConfig.ConditionUser = "oxod";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = restore;
      TimeoutStartSec = 30;
    };
  };
}
