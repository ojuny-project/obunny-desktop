{ lib, pkgs }:
{ colors }:
let
  basePng = pkgs.runCommand "obunny-wallpaper-base.png" {
    nativeBuildInputs = [ pkgs.librsvg ];
  } ''
    rsvg-convert -w 1920 -h 1080 ${./wallpapers/base.svg} -o $out
  '';

  fills = [
    {
      color = "fbf1f2";
      slot = "base00";
    }
    {
      color = "585062";
      slot = "base07";
    }
    {
      color = "d57e85";
      slot = "base08";
    }
    {
      color = "ebb790";
      slot = "base09";
    }
    {
      color = "dcb16c";
      slot = "base0A";
    }
    {
      color = "a3b367";
      slot = "base0B";
    }
    {
      color = "69a9a7";
      slot = "base0C";
    }
    {
      color = "7297b9";
      slot = "base0D";
    }
    {
      color = "bb99b4";
      slot = "base0E";
    }
  ];
in
import ./mk-recolored-image.nix { inherit lib pkgs; } {
  name = "obunny-wallpaper.png";
  base = basePng;
  inherit fills colors;
}
