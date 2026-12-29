{ pkgs, lib, inputs, mango }:
let
  theme = import ../../lib/theme.nix { inherit lib; };
  colors = theme.cupcake;
  palette = theme.mkPalette colors;
  appsLib = import ../../lib/apps.nix { inherit lib pkgs; };
  apps = appsLib.gnome;

  configLib = import ../../lib/mk-config.nix {
    inherit lib pkgs colors apps;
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

  icons = import ../../lib/mk-icons.nix {
    inherit lib pkgs;
    duxIconsSrc = inputs.dux-icons;
    inherit palette apps;
  };

  drawer = import ../../lib/mk-drawer.nix {
    inherit lib pkgs apps;
    duxIconsTheme = icons.theme;
    drawerCssFile = configLib.files.drawerCssFile;
    columns = 6;
    iconSize = 64;
    palette = configLib.palette;
  };

  linker = import ../../lib/mk-linker.nix {
    inherit lib pkgs;
    configLinks = configLib.configLinks;
  };

  wvkbd = inputs.wvkbd.packages.${pkgs.stdenv.hostPlatform.system}.default;

  helpers = import ../../lib/mk-packages.nix {
    inherit lib pkgs palette wvkbd mango drawer;
  };

  extraPackages =
    [
      pkgs.waybar
      pkgs.swaynotificationcenter
      drawer
      helpers.polkitAgent
      helpers.osk
      helpers.oskToggle
      helpers.screenshot
      helpers.clipboard
      helpers.close
      helpers.rotation
      helpers.lock
      helpers.powerMenu
      pkgs.nwg-drawer
      pkgs.wlogout
      pkgs.gtklock
      pkgs.wofi
      pkgs.cliphist
      pkgs.wl-clipboard
      pkgs.wl-clip-persist
      pkgs.grim
      pkgs.slurp
      pkgs.satty
      pkgs.swaybg
      pkgs.nerd-fonts.symbols-only
      wvkbd
      pkgs.iio-sensor-proxy
      pkgs.wlr-randr
      pkgs.polkit_gnome
      icons.theme
    ]
    ++ map (app: app.package) apps;

  session = import ../../lib/mk-session.nix {
    inherit lib pkgs mango;
    configLinker = linker;
    inherit extraPackages;
  };
in
pkgs.writeShellApplication {
  name = "obunny-desktop";
  runtimeInputs = [ pkgs.dbus pkgs.coreutils ];
  text = ''
    root="''${XDG_RUNTIME_DIR:-/tmp}/obunny-desktop-$$"
    export XDG_CONFIG_HOME="$root/config"
    export XDG_STATE_HOME="$root/state"
    export XDG_CACHE_HOME="$root/cache"
    export XDG_DATA_HOME="$root/data"
    mkdir -p "$XDG_CONFIG_HOME" "$XDG_STATE_HOME" "$XDG_CACHE_HOME" "$XDG_DATA_HOME"
    install -d "$XDG_DATA_HOME/fonts"
    ln -sfn ${pkgs.nerd-fonts.symbols-only}/share/fonts/* "$XDG_DATA_HOME/fonts/" 2>/dev/null || true
    if [ -z "''${XDG_RUNTIME_DIR:-}" ]; then
      export XDG_RUNTIME_DIR="$root/runtime"
      mkdir -p "$XDG_RUNTIME_DIR"
      chmod 700 "$XDG_RUNTIME_DIR"
    fi

    cleanup() {
      rm -rf "$root"
    }
    trap cleanup EXIT

    ${linker}/bin/obunny-config

    if [ ! -e /run/opengl-driver ]; then
      export __EGL_VENDOR_LIBRARY_FILENAMES="${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json''${__EGL_VENDOR_LIBRARY_FILENAMES:+:$__EGL_VENDOR_LIBRARY_FILENAMES}"
      export GBM_BACKENDS_PATH="${pkgs.mesa}/lib/gbm''${GBM_BACKENDS_PATH:+:$GBM_BACKENDS_PATH}"
      export LIBGL_DRIVERS_PATH="${pkgs.mesa}/lib/dri''${LIBGL_DRIVERS_PATH:+:$LIBGL_DRIVERS_PATH}"
      export LIBGL_ALWAYS_SOFTWARE="''${LIBGL_ALWAYS_SOFTWARE:-1}"
    fi

    dbus-run-session --config-file=${pkgs.dbus}/share/dbus-1/session.conf -- ${session.sessionScript}/bin/obunny-session "$@"
  '';
}
