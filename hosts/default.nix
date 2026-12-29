{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations = let
    inherit (inputs.nixpkgs.lib) nixosSystem;

    homeImports = import "${self}/home/profiles";

    hm = profile: {
      home-manager = {
        users.oxod.imports = profile;
        extraSpecialArgs = specialArgs;
        backupFileExtension = ".hm-backup";
      };
    };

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

        (hm homeImports.main)
      ];
    };
  };
}
