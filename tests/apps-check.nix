{ pkgs, lib }:
let
  appsLib = import ../lib/apps.nix { inherit lib pkgs; };
in
assert appsLib.gnome != [ ];
assert lib.all (a: builtins.elem a.category appsLib.categoryNames) appsLib.gnome;
assert lib.all (a: !(lib.hasInfix "terminal" a.desktop) && !(lib.hasInfix "terminal" a.icon)) appsLib.gnome;
pkgs.runCommand "check-obunny-apps" { } "touch $out"
