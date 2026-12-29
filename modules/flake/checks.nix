{ self, inputs, ... }:
{
  perSystem = { pkgs, lib, ... }: {
    checks = {
      theme = import ../../tests/theme-check.nix { inherit pkgs lib; };
      config = import ../../tests/config-check.nix { inherit pkgs lib; };
      apps = import ../../tests/apps-check.nix { inherit pkgs lib; };
      icons = import ../../tests/icons-check.nix {
        inherit pkgs lib;
        duxIconsSrc = inputs.dux-icons;
      };
    };

    apps.ci = {
      type = "app";
      program = "${
        pkgs.writeShellApplication {
          name = "ci";
          runtimeInputs = [ pkgs.nix ];
          text = ''
            exec nix flake check "$@"
          '';
        }
      }/bin/ci";
    };
  };
}
