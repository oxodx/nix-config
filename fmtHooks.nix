{inputs, ...}: {
  imports = [
    inputs.git-hooks.flakeModule
    inputs.treefmt-nix.flakeModule
  ];

  perSystem = {
    pre-commit.settings = {
      excludes = ["^flake\\.lock$"];
      # Let the editor and `nix fmt` write; commits only check formatting.
      hooks = {
        alejandra = {
          enable = true;
          settings.check = true;
        };
        prettier = {
          enable = true;
          files = "\\.(cjs|css|html|js|json|json5|jsx|md|mdx|mjs|scss|ts|tsx|vue|ya?ml)$";
          settings = {
            check = true;
            list-different = false;
            write = false;
          };
        };
      };
    };

    treefmt.programs = {
      alejandra.enable = true;
      prettier.enable = true;
    };
  };
}
