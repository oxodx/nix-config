{
  lib,
  pkgs,
  mylib,
  config,
  ...
}: let
  cfg = config.programs.gpg;
  gpg = "${cfg.package}/bin/gpg";
  signingKey = lib.escapeShellArg config.programs.git.signing.key;
  identity = lib.escapeShellArg "${config.home.homeDirectory}/.ssh/laptop_ed25519";
  backup = ../../secrets/git-signing.age;
in {
  programs.gpg = {
    publicKeys = [{source = mylib.relativeToRoot "secrets/git-signing.asc";}];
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
    scdaemonSettings.disable-ccid = true;
  };

  home.activation.restoreGitSigningKey = lib.hm.dag.entryAfter ["importGpgKeys"] ''
    restoreGitSigningKey() (
      export GNUPGHOME=${lib.escapeShellArg cfg.homedir}
      if ${gpg} --batch --list-secret-keys ${signingKey} >/dev/null 2>&1; then
        return 0
      fi

      # Do not leave a decrypted copy of the backup on disk.
      ${lib.getExe pkgs.age} --decrypt -i ${identity} ${backup} \
        | ${gpg} --batch --no-tty --import || return 1
      ${gpg} --batch --list-secret-keys ${signingKey} >/dev/null
    )
    run restoreGitSigningKey
  '';
}
