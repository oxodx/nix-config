{
  self,
  inputs,
  ...
}: {
  systems = ["x86_64-linux"];

  perSystem = {
    pkgs,
    system,
    ...
  }: {
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };

    packages = {
      bibata-hyprcursor = pkgs.callPackage ./bibataHyprcursor {};
    };
  };
}
