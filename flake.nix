{
  description = "oxod's nixos configuration.";

  outputs = inputs @ {
    flake-parts,
    nixpkgs,
    ...
  }:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["x86_64-linux"];

      imports = [
        ./hosts
        ./pkgs
        ./fmtHooks.nix
      ];

      perSystem = {
        pkgs,
        config,
        ...
      }: {
        devShells.default = pkgs.mkShell {
          name = "nixshell";
          packages = with pkgs; [
            git
            nixd
            alejandra
            prettier
          ];
          env.DIRENV_LOG_FORMAT = "";
          shellHook = "${config.pre-commit.installationScript}";
        };
      };
    };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    catppuccin.url = "github:catppuccin/nix";
    catppuccin.inputs.nixpkgs.follows = "nixpkgs";
    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
    git-hooks.url = "github:cachix/git-hooks.nix";
    git-hooks.inputs.nixpkgs.follows = "nixpkgs";
    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";
    agenix.url = "github:ryantm/agenix";
    agenix.inputs.nixpkgs.follows = "nixpkgs";
    mattpocock-skills.url = "github:mattpocock/skills/v1.3.2";
    mattpocock-skills.flake = false;
    i-have-adhd.url = "github:ayghri/i-have-adhd/v0.5.0";
    i-have-adhd.flake = false;
    humanizer.url = "github:blader/humanizer/v5.0.2";
    humanizer.flake = false;
    ponytail.url = "github:DietrichGebert/ponytail/v5.4.0";
    ponytail.flake = false;
  };
}
