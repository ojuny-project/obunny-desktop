{ self, inputs, ... }:
{
  perSystem = { pkgs, system, ... }: {
    packages.default = pkgs.callPackage ../../packages/desktop-runner {
      inherit inputs;
      mango = inputs.mangowm.packages.${system}.mango.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [ ../../patches/mango-touch-overview.patch ];
      });
    };
    packages.obunny-desktop = pkgs.callPackage ../../packages/desktop-runner {
      inherit inputs;
      mango = inputs.mangowm.packages.${system}.mango.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [ ../../patches/mango-touch-overview.patch ];
      });
    };
  };
}
