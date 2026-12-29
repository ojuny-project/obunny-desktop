{ lib, ... }:
{
  flake.modules.nixos.obunny-desktop-options = { lib, pkgs, ... }: {
    imports = [
      (import ../../lib/obunny-options.nix { inherit lib pkgs; })
    ];
  };
}
