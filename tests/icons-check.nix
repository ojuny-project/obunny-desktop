{ pkgs, lib, duxIconsSrc }:
let
  theme = import ../lib/theme.nix { inherit lib; };
  palette = theme.mkPalette theme.cupcake;
  appsLib = import ../lib/apps.nix { inherit lib pkgs; };
  icons = import ../lib/mk-icons.nix {
    inherit lib pkgs duxIconsSrc palette;
    apps = appsLib.gnome;
  };
in
assert lib.hasInfix "\"tile\"" icons.tilesJson;
assert lib.hasInfix "\"ring\"" icons.tilesJson;
assert lib.hasInfix (palette.color "base07") icons.tilesJson;
pkgs.runCommand "check-obunny-icons" { } "touch $out"
