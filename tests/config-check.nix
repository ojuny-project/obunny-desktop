{ pkgs, lib }:
let
  theme = import ../lib/theme.nix { inherit lib; };
  appsLib = import ../lib/apps.nix { inherit lib pkgs; };
  mkc = import ../lib/mk-config.nix {
    inherit lib pkgs;
    colors = theme.cupcake;
    apps = appsLib.gnome;
    osk = {
      enable = true;
    };
    rotation = {
      enable = true;
      outputs = [ ];
    };
    waybar = {
      enable = true;
    };
    notifications = {
      enable = true;
    };
    drawer = {
      enable = true;
      columns = 6;
      iconSize = 64;
    };
    powerMenu = {
      enable = true;
    };
    lock = {
      enable = true;
    };
    screenshot = {
      enable = true;
    };
    clipboard = {
      enable = true;
    };
  };
in
assert lib.hasInfix "[global]" mkc.mangoToml;
assert lib.hasInfix "[[rule.tag_rule]]" mkc.mangoToml;
assert lib.hasInfix "\"SUPER+Tab\" = \"toggleoverview\"" mkc.mangoToml;
assert lib.hasInfix "custom/overview" mkc.waybarConfigJson;
assert lib.hasInfix "\"clock\"" mkc.waybarConfigJson;
assert lib.hasInfix "custom/notification" mkc.waybarConfigJson;
assert lib.hasInfix "#custom-close" mkc.style.waybarCss;
assert lib.hasInfix "#clock" mkc.style.waybarCss;
assert lib.hasInfix ".control-center" mkc.style.swayncCss;
assert lib.hasInfix "#shutdown" mkc.style.wlogoutCss;
assert mkc.configLinks ? "mango/obunny.toml";
assert mkc.configLinks ? "swaync/config.json";
assert mkc.configLinks ? "swaync/style.css";
pkgs.runCommand "check-obunny-config" { } "touch $out"
