{ lib, pkgs, duxIconsSrc, palette, apps }:
let
  duxIcons = pkgs.buildGoModule {
    pname = "dux-icons";
    version = "0.4.2-unstable-2026-12-18";
    src = duxIconsSrc;
    vendorHash = null;
    subPackages = [ "cmd/dux-icons" ];

    meta = {
      description = "Icon theme generator that follows Material colors";
      homepage = "https://github.com/duxlabs-dev/dux-icons";
      license = pkgs.lib.licenses.mit;
      mainProgram = "dux-icons";
      platforms = pkgs.lib.platforms.linux;
    };
  };

  glyph = palette.color "base00";
  ink = palette.color "base07";
  defaultTile = palette.fill "other" 82;

  tileFor = app: {
    tile = palette.fill app.category 82;
    glyph = glyph;
    ring = ink;
  };

  appsConfig = lib.listToAttrs (
    map (app: lib.nameValuePair app.icon (tileFor app)) apps
  );

  tilesJson = builtins.toJSON {
    apps = appsConfig;
  };

  tilesFile = pkgs.writeText "obunny-dux-icons-tiles.json" tilesJson;

  dataDirs = lib.unique (
    map (app: "${app.package}/share") apps
    ++ [
      "${pkgs.adwaita-icon-theme}/share"
      "${pkgs.hicolor-icon-theme}/share"
    ]
  );

  theme = pkgs.runCommand "obunny-dux-icons-theme" {
    nativeBuildInputs = [ duxIcons ];
    XDG_DATA_DIRS = lib.concatStringsSep ":" dataDirs;
  } ''
    export HOME="$TMPDIR/home"
    export XDG_DATA_HOME="$TMPDIR/data"
    export XDG_CACHE_HOME="$TMPDIR/cache"
    mkdir -p "$HOME" "$XDG_DATA_HOME" "$XDG_CACHE_HOME" "$out/share/icons"
    ${duxIcons}/bin/dux-icons \
      --out "$out/share/icons/dux-icons" \
      --tile ${lib.escapeShellArg defaultTile} \
      --glyph ${lib.escapeShellArg glyph} \
      --shape rounded \
      --shadow \
      --highlight \
      --finish-strength 60 \
      --inherits Adwaita,hicolor \
      ${lib.optionalString (apps != [ ]) "--tiles ${tilesFile}"}
  '';
in
{
  inherit theme tilesJson tilesFile duxIcons;
}
