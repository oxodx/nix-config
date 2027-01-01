{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (config) home xdg;
  user = config.users.users.oxod;
  fileType = lib.types.submodule {
    options = {
      text = lib.mkOption {
        type = lib.types.nullOr lib.types.lines;
        default = null;
      };
      source = lib.mkOption {
        type = lib.types.nullOr (lib.types.either lib.types.path lib.types.str);
        default = null;
      };
      mutable = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Install a writable copy without overwriting existing user files.";
      };
    };
  };
  fileOption = lib.mkOption {
    type = lib.types.attrsOf fileType;
    default = {};
  };
  homePath = suffix:
    lib.mkOption {
      type = lib.types.str;
      default = "${user.home}/${suffix}";
    };
  relative = path: lib.removePrefix "${user.home}/" path;
  valid = path: lib.all (part: !(builtins.elem part ["" "." ".."])) (lib.splitString "/" path);
  locations = {
    XDG_CONFIG_HOME = xdg.configHome;
    XDG_CACHE_HOME = xdg.cacheHome;
    XDG_DATA_HOME = xdg.dataHome;
    XDG_STATE_HOME = xdg.stateHome;
  };
  entriesAt = prefix:
    lib.mapAttrsToList (name: file: {
      name = prefix + name;
      value = file;
    });
  entries =
    entriesAt "" home.file
    ++ entriesAt "${relative xdg.configHome}/" xdg.configFile
    ++ entriesAt "${relative xdg.cacheHome}/" xdg.cacheFile
    ++ entriesAt "${relative xdg.dataHome}/" xdg.dataFile
    ++ entriesAt "${relative xdg.stateHome}/" xdg.stateFile;
  files = builtins.listToAttrs entries;
  tree = pkgs.linkFarm "home-files" (lib.mapAttrsToList (name: file: {
      inherit name;
      path =
        if (file.text == null) == (file.source == null)
        then throw "Home file ${name} requires exactly one of text and source"
        else if file.text != null
        then pkgs.writeText (lib.strings.sanitizeDerivationName (builtins.baseNameOf name)) file.text
        else if lib.hasPrefix "/" (toString file.source)
        then file.source
        else throw "Home file ${name} requires an absolute source path";
    })
    files);
  manifest = pkgs.writeText "home-files.json" (builtins.toJSON {
    files = builtins.mapAttrs (_: file: file.mutable) files;
    retired = home.retiredFiles;
    directories = home.directories;
  });
in {
  imports = [./retire.nix];

  options = {
    home = {
      file = fileOption;
      retiredFiles = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = [];
      };
      directories = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = [];
      };
    };
    xdg = {
      configHome = homePath ".config";
      cacheHome = homePath ".local/cache";
      dataHome = homePath ".local/share";
      stateHome = homePath ".local/state";
      configFile = fileOption;
      cacheFile = fileOption;
      dataFile = fileOption;
      stateFile = fileOption;
    };
  };

  config = {
    assertions = [
      {
        assertion = lib.all (path: lib.hasPrefix "${user.home}/" path && valid (relative path)) (builtins.attrValues locations);
        message = "XDG file directories must be inside the user's home directory.";
      }
      {
        assertion = lib.all valid (builtins.attrNames files ++ home.retiredFiles ++ home.directories);
        message = "Home file targets must be relative paths inside the user's home directory.";
      }
      {
        assertion = builtins.length entries == builtins.length (builtins.attrNames files) && lib.all (name: !(builtins.hasAttr name files)) home.retiredFiles;
        message = "Home file targets must be unique and cannot also be retired.";
      }
    ];
    environment.sessionVariables = locations;
    environment.etc."home-files".source = tree;
    system.activationScripts.homeFiles = {
      deps = ["etc" "users"];
      text = ''
        ${lib.getExe' pkgs.util-linux "runuser"} -u ${user.name} -- \
          ${lib.getExe pkgs.python3} ${./install.py} ${lib.escapeShellArg user.home} ${manifest}
      '';
    };
  };
}
