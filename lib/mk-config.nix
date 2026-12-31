{ lib, pkgs, colors, apps, osk, rotation, waybar, drawer, powerMenu, lock, screenshot, clipboard, notifications, idleLock ? { enable = false; timeoutMinutes = 10; }, font ? null }:
let
  theme = import ./theme.nix { inherit lib; };
  palette = (theme.mkPalette colors) // (if font == null then { } else { inherit font; });
  style = import ./mk-style.nix { inherit lib palette; };
  toTOML = (import ./to-toml.nix { inherit lib; }).toTOML;
  mangoDefaults = import ./defaults/mango.nix { inherit lib; };
  waybarDefaults = import ./defaults/waybar.nix { inherit lib; };
  swayncDefaults = import ./defaults/swaync.nix { inherit lib; };

  flattenAttrs =
    attrs:
    let
      go =
        prefix: values:
        builtins.foldl' (
          acc: key:
          let
            v = values.${key};
            newKey = if prefix == "" then key else "${prefix}_${key}";
          in
          acc // (if builtins.isAttrs v then go newKey v else { "${newKey}" = v; })
        ) { } (builtins.attrNames values);
    in
    go "" attrs;

  wallpaperFile = import ./mk-wallpaper.nix { inherit lib pkgs; } {
    inherit colors;
  };

  execOnce =
    [ "${pkgs.swaybg}/bin/swaybg -i ${wallpaperFile} -m fill" ]
    ++ mangoDefaults.execOnce
    ++ lib.optional waybar.enable "waybar"
    ++ lib.optional notifications.enable "swaync"
    ++ lib.optionals clipboard.enable [
      "wl-clip-persist --clipboard regular"
      "wl-paste --type text --watch cliphist store"
      "wl-paste --type image --watch cliphist store"
    ]
    ++ lib.optional rotation.enable "obunny-rotation"
    ++ lib.optional lock.enable (
      "swayidle -w "
      + lib.optionalString idleLock.enable "timeout ${toString (idleLock.timeoutMinutes * 60)} '${pkgs.systemd}/bin/loginctl lock-session' "
      + "lock 'obunny-lock'"
    );

  rules = lib.filterAttrs (_: value: value != [ ]) mangoDefaults.rules;

  global = flattenAttrs mangoDefaults.global // {
    exec_once = execOnce;
  };

  sections = [
    {
      name = "global";
      value = global;
    }
    {
      name = "env";
      value = mangoDefaults.env;
    }
    {
      name = "bind";
      value = mangoDefaults.binds;
    }
    {
      name = "rule";
      value = rules;
    }
  ];

  mangoToml = toTOML sections;

  centerModules = lib.filter (
    module:
    !(
      (!osk.enable && module == "custom/keyboard")
      || (!drawer.enable && module == "custom/drawer")
      || (!powerMenu.enable && module == "custom/power")
      || (!screenshot.enable && module == "custom/screenshot")
    )
  ) waybarDefaults.config."modules-center";

  rightModules = lib.filter (
    module: !(!notifications.enable && module == "custom/notification")
  ) waybarDefaults.config."modules-right";

  waybarConfigObj = waybarDefaults.config // {
    "modules-center" = centerModules;
    "modules-right" = rightModules;
  };

  waybarConfigJson = builtins.toJSON waybarConfigObj;

  swayncConfigJson = builtins.toJSON swayncDefaults.config;

  wlogoutLayout = [
    {
      label = "lock";
      action = "obunny-lock";
      text = "󰌾";
      keybind = "l";
    }
    {
      label = "logout";
      action = "mmsg dispatch quit";
      text = "󰍃";
      keybind = "o";
    }
    {
      label = "suspend";
      action = "systemctl suspend";
      text = "󰒲";
      keybind = "s";
    }
    {
      label = "hibernate";
      action = "systemctl hibernate";
      text = "󰋣";
      keybind = "h";
    }
    {
      label = "reboot";
      action = "systemctl reboot";
      text = "󰜉";
      keybind = "r";
    }
    {
      label = "shutdown";
      action = "systemctl poweroff";
      text = "󰐥";
      keybind = "p";
    }
  ];

  wlogoutLayoutJson = lib.concatStringsSep "\n" (map builtins.toJSON wlogoutLayout) + "\n";

  sattyConfig = ''
    [general]
    title = "Obunny Screenshot"
    early-exit = ["all"]
    actions-on-enter = ["save-to-file"]
    actions-on-escape = ["exit"]
    copy-command = "wl-copy"

    [font]
    family = "${palette.font}"

    [color-palette]
    palette = [
      "${palette.accent "stop"}ff",
      "${palette.accent "session"}ff",
      "${palette.accent "learn"}ff",
      "${palette.accent "view"}ff",
      "${palette.accent "tools"}ff",
      "${palette.accent "edit"}ff",
      "${palette.accent "play"}ff",
    ]
  '';

  mangoConfigFile = pkgs.writeText "obunny-mango.toml" mangoToml;
  waybarConfigFile = pkgs.writeText "obunny-waybar.jsonc" waybarConfigJson;
  waybarStyleFile = pkgs.writeText "obunny-waybar.css" style.waybarCss;
  swayncConfigFile = pkgs.writeText "obunny-swaync-config.json" swayncConfigJson;
  swayncStyleFile = pkgs.writeText "obunny-swaync-style.css" style.swayncCss;
  drawerCssFile = pkgs.writeText "obunny-drawer.css" style.drawerCss;
  wlogoutLayoutFile = pkgs.writeText "obunny-wlogout-layout" wlogoutLayoutJson;
  wlogoutStyleFile = pkgs.writeText "obunny-wlogout.css" style.wlogoutCss;
  lockStyleFile = pkgs.writeText "obunny-gtklock.css" style.lockCss;
  lockConfigFile = pkgs.writeText "obunny-gtklock.ini" ''
    [main]
    style=${lockStyleFile}
    background=${wallpaperFile}
  '';
  wofiStyleFile = pkgs.writeText "obunny-wofi.css" style.wofiCss;
  sattyConfigFile = pkgs.writeText "obunny-satty.toml" sattyConfig;

  configLinks = {
    "mango/obunny.toml" = mangoConfigFile;
    "waybar/config.jsonc" = waybarConfigFile;
    "waybar/style.css" = waybarStyleFile;
    "swaync/config.json" = swayncConfigFile;
    "swaync/style.css" = swayncStyleFile;
    "nwg-drawer/drawer.css" = drawerCssFile;
    "wlogout/layout" = wlogoutLayoutFile;
    "wlogout/style.css" = wlogoutStyleFile;
    "gtklock/style.css" = lockStyleFile;
    "gtklock/config.ini" = lockConfigFile;
    "wofi/style.css" = wofiStyleFile;
    "satty/config.toml" = sattyConfigFile;
  };
in
{
  inherit palette style mangoToml waybarConfigJson mangoConfigFile;
  inherit swayncConfigJson swayncConfigFile swayncStyleFile;
  inherit
    waybarConfigFile
    waybarStyleFile
    drawerCssFile
    wlogoutLayoutFile
    wlogoutStyleFile
    lockStyleFile
    lockConfigFile
    wofiStyleFile
    sattyConfigFile
    wallpaperFile
    configLinks
    ;
  files = {
    mangoConfigFile = mangoConfigFile;
    waybarConfigFile = waybarConfigFile;
    waybarStyleFile = waybarStyleFile;
    swayncConfigFile = swayncConfigFile;
    swayncStyleFile = swayncStyleFile;
    drawerCssFile = drawerCssFile;
    wlogoutLayoutFile = wlogoutLayoutFile;
    wlogoutStyleFile = wlogoutStyleFile;
    lockStyleFile = lockStyleFile;
    lockConfigFile = lockConfigFile;
    wofiStyleFile = wofiStyleFile;
    sattyConfigFile = sattyConfigFile;
    wallpaperFile = wallpaperFile;
  };
}
