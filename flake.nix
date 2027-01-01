{
  description = "oxod's nixos configuration.";

  outputs = inputs @ {
    self,
    nixpkgs,
    ...
  }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
    inherit (import ./fmtHooks.nix {inherit inputs pkgs self system;}) pre-commit treefmt;
  in {
    nixosConfigurations = import ./hosts {inherit inputs self;};
    packages.${system} = import ./pkgs {inherit pkgs;};

    checks.${system} = {
      inherit pre-commit;
      treefmt = treefmt.build.check self;
    };
    formatter.${system} = treefmt.build.wrapper;

    devShells.${system}.default = pkgs.mkShell {
      name = "nixshell";
      packages = with pkgs; [
        git
        nixd
        alejandra
        prettier
      ];
      env.DIRENV_LOG_FORMAT = "";
      shellHook = pre-commit.config.installationScript;
    };
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";
    catppuccin.url = "github:catppuccin/nix";
    catppuccin.inputs.nixpkgs.follows = "nixpkgs";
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
