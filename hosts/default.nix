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

    mod = "${self}/system";

    defaults = import mod;

    specialArgs = {inherit inputs self;};
  in {
    laptop = nixosSystem {
      inherit specialArgs;
      modules =
        defaults
        ++ [
          ./laptop
          inputs.home-manager.nixosModules.home-manager
          (hm homeImports.main)
        ];
    };
  };
}
