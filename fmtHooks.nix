{inputs, ...}: {
  imports = [
    inputs.git-hooks.flakeModule
    inputs.treefmt-nix.flakeModule
  ];

  perSystem = {
    pre-commit.settings = {
      excludes = ["flake.lock"];
      hooks.treefmt = {
        enable = true;
        settings.fail-on-change = false;
      };
    };

    treefmt.programs = {
      alejandra.enable = true;
      prettier.enable = true;
    };
  };
}
