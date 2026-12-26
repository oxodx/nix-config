{inputs, ...}: {
  imports = [inputs.home-manager.nixosModule.default];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
  };
}
