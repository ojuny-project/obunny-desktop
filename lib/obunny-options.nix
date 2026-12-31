{ lib, pkgs }:
let
  inherit (lib) mkEnableOption mkOption types;

  categoryType = types.enum [
    "stop"
    "session"
    "learn"
    "view"
    "tools"
    "edit"
    "play"
    "other"
  ];

  appModule = types.submodule {
    options = {
      package = mkOption {
        type = types.package;
        description = "Application package providing the desktop entry.";
      };
      desktop = mkOption {
        type = types.str;
        description = "Desktop entry file name under share/applications.";
      };
      icon = mkOption {
        type = types.str;
        description = "Icon name used by the icon theme generator.";
      };
      category = mkOption {
        type = categoryType;
        default = "other";
        description = "Semantic category color role.";
      };
      users = mkOption {
        type = types.listOf types.str;
        default = [ ];
        description = "Usernames allowed to see this application. Empty means unrestricted unless groups is set.";
      };
      groups = mkOption {
        type = types.listOf types.str;
        default = [ ];
        description = "Unix groups allowed to see this application. Empty means unrestricted unless users is set.";
      };
    };
  };
in
{
  options.desktop.obunny = {
    enable = mkEnableOption "the Obunny desktop session";

    apps = mkOption {
      type = types.listOf appModule;
      default = [ ];
      description = "Allowlisted applications shown in the session; each carries its desktop entry, icon name and semantic category.";
    };

    greeter.enable =
      mkEnableOption "the GDM greeter and display manager for the Obunny session"
      // {
        default = true;
      };

    stylix.enable =
      mkEnableOption "the Obunny Stylix defaults for palette, wallpaper, fonts and icons with override priority"
      // {
        default = true;
      };

    gnomeApps.enable =
      mkEnableOption "the basic GNOME application set (Nautilus, GNOME Text Editor, GNOME Calculator, Evince, Eye of GNOME, Totem, GNOME Music) on the allowlist"
      // {
        default = true;
      };

    waybar.enable = mkEnableOption "the Obunny bottom bar" // {
      default = true;
    };

    notifications.enable =
      mkEnableOption "the Obunny notification center and notification daemon"
      // {
        default = true;
      };

    drawer = {
      enable = mkEnableOption "the Obunny app drawer" // {
        default = true;
      };
      columns = mkOption {
        type = types.ints.positive;
        default = 6;
        description = "Number of icon columns in the app drawer.";
      };
      iconSize = mkOption {
        type = types.ints.positive;
        default = 64;
        description = "Icon size in pixels in the app drawer.";
      };
    };

    powerMenu.enable = mkEnableOption "the Obunny power menu" // {
      default = true;
    };

    lock.enable = mkEnableOption "the Obunny lock screen" // {
      default = true;
    };

    idleLock = {
      enable = mkEnableOption "the Obunny idle lock" // {
        default = false;
      };
      timeoutMinutes = mkOption {
        type = types.ints.positive;
        default = 10;
        description = "Idle timeout before the lock screen starts.";
      };
    };

    screenshot.enable = mkEnableOption "the Obunny screenshot helper" // {
      default = true;
    };

    clipboard.enable = mkEnableOption "the Obunny clipboard history" // {
      default = true;
    };

    osk.enable = mkEnableOption "the Obunny on-screen keyboard" // {
      default = true;
    };

    rotation = {
      enable = mkEnableOption "the Obunny auto-rotation helper" // {
        default = true;
      };
      outputs = mkOption {
        type = types.listOf types.str;
        default = [ ];
        description = "Output names for rotation; empty auto-detects from wlr-randr.";
      };
    };
  };
}
