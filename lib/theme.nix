{ lib }:
let
  roles = {
    stop = "base08";
    session = "base09";
    learn = "base0A";
    view = "base0B";
    tools = "base0C";
    edit = "base0D";
    play = "base0E";
    other = "base0F";
  };

  structural = {
    paper = "base00";
    raised = "base01";
    surface = "base02";
    muted = "base03";
    secondary = "base04";
    body = "base05";
    strong = "base06";
    ink = "base07";
  };

  cupcake = {
    base00 = "fbf1f2";
    base01 = "f2f1f4";
    base02 = "d8d5dd";
    base03 = "bfb9c6";
    base04 = "a59daf";
    base05 = "8b8198";
    base06 = "72677e";
    base07 = "585062";
    base08 = "d57e85";
    base09 = "ebb790";
    base0A = "dcb16c";
    base0B = "a3b367";
    base0C = "69a9a7";
    base0D = "7297b9";
    base0E = "bb99b4";
    base0F = "baa58c";
  };

  stripHash =
    value:
    if builtins.substring 0 1 value == "#" then
      builtins.substring 1 (builtins.stringLength value - 1) value
    else
      value;

  hexDigits = {
    "0" = 0;
    "1" = 1;
    "2" = 2;
    "3" = 3;
    "4" = 4;
    "5" = 5;
    "6" = 6;
    "7" = 7;
    "8" = 8;
    "9" = 9;
    "a" = 10;
    "b" = 11;
    "c" = 12;
    "d" = 13;
    "e" = 14;
    "f" = 15;
    "A" = 10;
    "B" = 11;
    "C" = 12;
    "D" = 13;
    "E" = 14;
    "F" = 15;
  };

  digit = c: hexDigits.${c};
  pair = s: digit (builtins.substring 0 1 s) * 16 + digit (builtins.substring 1 1 s);

  hexToRgb =
    value:
    let
      s = stripHash value;
    in
    {
      r = pair (builtins.substring 0 2 s);
      g = pair (builtins.substring 2 2 s);
      b = pair (builtins.substring 4 2 s);
    };

  hexChars = [
    "0"
    "1"
    "2"
    "3"
    "4"
    "5"
    "6"
    "7"
    "8"
    "9"
    "a"
    "b"
    "c"
    "d"
    "e"
    "f"
  ];

  char = n: builtins.elemAt hexChars n;
  byte = n: char (n / 16) + char (n - (n / 16) * 16);

  rgbToHex = { r, g, b }: "#" + byte r + byte g + byte b;

  mix =
    a: b: weight:
    let
      x = hexToRgb a;
      y = hexToRgb b;
      blend = cx: cy: (cx * weight + cy * (100 - weight)) / 100;
    in
    rgbToHex {
      r = blend x.r y.r;
      g = blend x.g y.g;
      b = blend x.b y.b;
    };

  font = "Nunito";

  mkPalette =
    colors:
    let
      base = key: "#" + stripHash colors.${key};
    in
    {
      inherit roles structural font base;
      color = base;
      accent = role: base roles.${role};
      fill = role: weight: mix (base roles.${role}) (base "base00") weight;
    };
in
{
  inherit roles structural cupcake font mkPalette mix;
  scheme = cupcake;
}
