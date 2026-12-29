{ self, inputs, ... }:
{
  perSystem = { pkgs, system, ... }: {
    packages.default = pkgs.callPackage ../../packages/desktop-runner {
      inherit inputs;
      mango = inputs.mangowm.packages.${system}.mango;
    };
    packages.obunny-desktop = pkgs.callPackage ../../packages/desktop-runner {
      inherit inputs;
      mango = inputs.mangowm.packages.${system}.mango;
    };
  };
}
