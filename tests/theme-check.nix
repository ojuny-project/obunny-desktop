{ pkgs, lib }:
let
  theme = import ../lib/theme.nix { inherit lib; };
in
assert builtins.length (builtins.attrNames theme.roles) == 8;
assert builtins.length (builtins.attrNames theme.structural) == 8;
assert theme.roles.stop == "base08";
assert theme.roles.other == "base0F";
assert theme.cupcake ? base0A;
assert theme.mix "#000000" "#ffffff" 50 == "#7f7f7f";
pkgs.runCommand "check-obunny-theme" { } "touch $out"
