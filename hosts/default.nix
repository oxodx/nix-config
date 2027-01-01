{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations = let
    inherit (inputs.nixpkgs.lib) nixosSystem;

    specialArgs = {
      inherit inputs self;
      mylib = import ../lib {inherit (inputs.nixpkgs) lib;};
    };
  in {
    laptop = nixosSystem {
      inherit specialArgs;
      modules = [
        ../system
        ./laptop
      ];
    };
  };
}
