{lib, ...}: let
  desktopFiles = ["share/applications/*.desktop"];

  flagArgument = separator: name: value:
    if value == false || value == null
    then []
    else if value == true || value == {}
    then [name]
    else if separator == " "
    then [name (toString value)]
    else ["${name}${separator}${toString value}"];

  flagArguments = separator: flags:
    lib.concatLists (lib.mapAttrsToList
      (name: value: lib.concatMap (flagArgument separator name) (lib.toList value))
      flags);

  defaultWrapper = {
    exePath,
    argumentsString,
    envString,
    preHook,
    ...
  }: ''
    ${envString}
    ${preHook}
    # shellcheck disable=SC2016
    exec ${lib.escapeShellArg exePath}${argumentsString} "$@"
  '';

  patchFiles = {
    package,
    patterns,
  }:
    lib.optionalString (patterns != []) ''
      patch_files() {
        local IFS= pattern="$1" file target
        for file in "$out"/$pattern; do
          [[ -L "$file" ]] || continue
          target=$(readlink -f "$file")
          grep -qF -- ${lib.escapeShellArg (toString package)} "$target" || continue
          rm "$file"
          substitute "$target" "$file" --replace-fail ${lib.escapeShellArg (toString package)} "$out"
          chmod --reference="$target" "$file"
        done
      }
      ${lib.concatMapStringsSep "\n" (pattern: "patch_files ${lib.escapeShellArg pattern}") patterns}
    '';

  # Use ["--config" file] for split options or ["--config=${file}"] for a joined option.
  wrapPackage = args @ {
    pkgs,
    package,
    arguments ? [],
    runtimeInputs ? [],
    env ? {},
    flags ? {},
    flagSeparator ? " ",
    preHook ? "",
    passthru ? {},
    aliases ? [],
    filesToPatch ? desktopFiles,
    wrapper ? defaultWrapper,
  }: let
    exePath = lib.getExe package;
    binName = baseNameOf exePath;
    outputs = package.outputs or ["out"];
    renderArguments = values: lib.concatMapStrings (value: " ${lib.escapeShellArg (toString value)}") values;
    flagsString = renderArguments (flagArguments flagSeparator flags);
    argumentsString = renderArguments arguments + flagsString;
    exportVariable = name: value:
      assert lib.assertMsg (builtins.match "[a-zA-Z_][a-zA-Z_0-9]*" name != null) "Invalid wrapper environment variable: ${name}"; ''
        # shellcheck disable=SC2016
        export ${name}=${lib.escapeShellArg (toString value)}
      '';
    envString = lib.concatStrings (lib.mapAttrsToList exportVariable env);
    launcher = pkgs.writeShellApplication {
      name = binName;
      inherit runtimeInputs;
      text = wrapper {
        inherit arguments argumentsString env envString exePath flags flagsString preHook;
      };
    };
  in
    pkgs.symlinkJoin {
      name = package.pname or package.name;
      inherit outputs;
      paths = [launcher package];
      meta = package.meta or {};
      passthru =
        (package.passthru or {})
        // passthru
        // {
          inherit aliases env flags preHook;
          override = overrides: wrapPackage (args // {package = package.override overrides;});
        };
      postBuild = ''
        ${patchFiles {
          inherit package;
          patterns = filesToPatch;
        }}
        ${lib.concatMapStringsSep "\n" (alias: ''
            ln -sf -- ${lib.escapeShellArg binName} "$out/bin"/${lib.escapeShellArg alias}
          '')
          aliases}
        ${lib.concatMapStringsSep "\n" (output: ''
          mkdir -p "${"$" + output}"
          ${lib.getExe' pkgs.lndir "lndir"} -silent ${lib.escapeShellArg (toString package.${output})} "${"$" + output}"
        '') (lib.filter (output: output != "out" && package ? ${output}) outputs)}
      '';
    };

  file = pkgs:
    lib.types.submodule ({
      name,
      config,
      ...
    }: {
      options = {
        content = lib.mkOption {
          type = lib.types.lines;
          description = "Contents of the generated file.";
        };
        path = lib.mkOption {
          type = lib.types.path;
          default = pkgs.writeText name config.content;
          defaultText = lib.literalExpression "pkgs.writeText name config.content";
          description = "Path to the generated file or a caller-supplied replacement.";
        };
      };
    });

  wrapperOptions = {
    options = with lib; {
      pkgs = mkOption {description = "Nixpkgs package set used to build the wrapper.";};
      package = mkOption {
        type = types.package;
        description = "Package whose main executable to wrap.";
      };
      arguments = mkOption {
        type = types.listOf types.unspecified;
        default = [];
        description = "Ordered command-line arguments, one argv entry per item.";
      };
      flags = mkOption {
        type = types.attrsOf types.unspecified;
        default = {};
        description = "Flags in --name=value form; true adds a bare flag, false or null omits it, and lists repeat it.";
      };
      env = mkOption {
        type = types.attrsOf types.str;
        default = {};
        description = "Environment variables exported before launch.";
      };
      extraPackages = mkOption {
        type = types.listOf types.package;
        default = [];
        description = "Packages added to the wrapper's runtime PATH.";
      };
      filesToPatch = mkOption {
        type = types.listOf types.str;
        default = desktopFiles;
        description = "Package-relative globs whose files should refer to the wrapped output instead of the original.";
      };
      passthru = mkOption {
        type = types.attrs;
        default = {};
        description = "Extra attributes exposed by the wrapped package.";
      };
    };
  };

  # The interface and caller settings share the same wrapper options and wlib.types.file helper.
  wrapModule = packageInterface: let
    eval = settings:
      lib.evalModules {
        modules = [
          ({config, ...}: {
            options = {
              interface = lib.mkOption {
                type = lib.types.deferredModule;
                default = packageInterface;
              };
              settings = lib.mkOption {
                type = lib.types.deferredModule;
                default = settings;
              };
              result = lib.mkOption {
                type = lib.types.deferredModule;
                default.imports = [wrapperOptions config.interface config.settings];
                apply = module:
                  lib.evalModules {
                    modules = [module];
                    specialArgs.wlib.types = {inherit file;};
                  };
              };
            };
          })
        ];
      };
  in {
    inherit ((eval {}).config.result) options;
    apply = settings: let
      configuration = eval settings;
      inherit (configuration.config.result) config;
    in
      wrapPackage {
        inherit (config) pkgs package arguments flags env filesToPatch;
        runtimeInputs = config.extraPackages;
        flagSeparator = "=";
        passthru = {inherit configuration settings;} // config.passthru;
      };
  };
in {
  inherit wrapModule wrapPackage;
  makeWrapper = wrapPackage;
}
