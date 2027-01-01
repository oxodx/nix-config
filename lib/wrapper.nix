{lib}: {
  # Use ["--config" file] for split options or ["--config=${file}"] for a joined option.
  wrapPackage = {
    pkgs,
    package,
    arguments ? [],
    filesToPatch ? ["share/applications/*.desktop"],
  }: let
    exePath = lib.getExe package;
    outputs = package.outputs or ["out"];
    argumentsString = lib.concatMapStrings (value: " ${lib.escapeShellArg (toString value)}") arguments;
    launcher = pkgs.writeShellApplication {
      name = baseNameOf exePath;
      text = ''
        # shellcheck disable=SC2016
        exec ${lib.escapeShellArg exePath}${argumentsString} "$@"
      '';
    };
  in
    pkgs.symlinkJoin {
      name = package.pname or package.name;
      inherit outputs;
      paths = [launcher package];
      meta = package.meta or {};
      passthru = package.passthru or {};
      postBuild = ''
        ${lib.optionalString (filesToPatch != []) ''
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
          ${lib.concatMapStringsSep "\n" (pattern: "patch_files ${lib.escapeShellArg pattern}") filesToPatch}
        ''}
        ${lib.concatMapStringsSep "\n" (output: ''
          mkdir -p "${"$" + output}"
          ${lib.getExe' pkgs.lndir "lndir"} -silent ${lib.escapeShellArg (toString package.${output})} "${"$" + output}"
        '') (lib.filter (output: output != "out" && package ? ${output}) outputs)}
      '';
    };
}
