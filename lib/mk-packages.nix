{ lib, pkgs, palette, wvkbd, mango, drawer }:
let
  stripHash =
    value:
    if builtins.substring 0 1 value == "#" then
      builtins.substring 1 (builtins.stringLength value - 1) value
    else
      value;

  screenshotText = lib.replaceStrings
    [ "@INK@" "@TOOLS@" ]
    [ (palette.color "base07") (palette.fill "tools" 52) ]
    (builtins.readFile ./scripts/screenshot.sh);

  wlogout = pkgs.wlogout.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      substituteInPlace main.c \
        --replace-fail 'static const int exclusive_level = -1;' 'static const int exclusive_level = 0;'
      substituteInPlace main.c \
        --replace-fail 'buttons[num_buttons - 1].yalign = 0.9;' 'buttons[num_buttons - 1].yalign = 0.5;'
    '';
  });

  oskRun = pkgs.writeShellApplication {
    name = "obunny-osk";
    runtimeInputs = [ pkgs.coreutils wvkbd ];
    text = ''
      pidfile="''${XDG_RUNTIME_DIR:-/tmp}/obunny-osk.pid"
      ${wvkbd}/bin/wvkbd-mobintl \
        --bg ${stripHash (palette.color "base00")} \
        --fg ${stripHash (palette.color "base02")} \
        --fg-sp ${stripHash (palette.fill "tools" 52)} \
        --press ${stripHash (palette.fill "edit" 82)} \
        --press-sp ${stripHash (palette.fill "tools" 82)} \
        --text ${stripHash (palette.color "base07")} \
        --text-sp ${stripHash (palette.color "base07")} \
        --text-press ${stripHash (palette.color "base07")} \
        --text-press-sp ${stripHash (palette.color "base07")} \
        --corner-radius 10 &
      pid=$!
      printf '%s\n' "$pid" > "$pidfile"
      trap 'rm -f "$pidfile"' EXIT
      wait "$pid"
    '';
  };
in
{
  polkitAgent = pkgs.writeShellApplication {
    name = "obunny-polkit-agent";
    runtimeInputs = [ pkgs.polkit_gnome ];
    text = ''
      exec ${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1
    '';
  };

  osk = oskRun;

  oskToggle = pkgs.writeShellApplication {
    name = "obunny-osk-toggle";
    runtimeInputs = [ pkgs.coreutils oskRun ];
    text = ''
      pidfile="''${XDG_RUNTIME_DIR:-/tmp}/obunny-osk.pid"
      if [ -f "$pidfile" ]; then
        pid="$(cat "$pidfile")"
        if kill -0 "$pid" 2>/dev/null; then
          kill -RTMIN "$pid"
          exit 0
        fi
        rm -f "$pidfile"
      fi
      nohup obunny-osk >/dev/null 2>&1 &
    '';
  };

  screenshot = pkgs.writeShellApplication {
    name = "obunny-screenshot";
    runtimeInputs = [ pkgs.grim pkgs.slurp pkgs.satty pkgs.coreutils ];
    text = screenshotText;
  };

  clipboard = pkgs.writeShellApplication {
    name = "obunny-clipboard";
    runtimeInputs = [ pkgs.cliphist pkgs.wl-clipboard pkgs.wofi pkgs.coreutils ];
    text = builtins.readFile ./scripts/clipboard.sh;
  };

  close = pkgs.writeShellApplication {
    name = "obunny-close";
    runtimeInputs = [ pkgs.coreutils pkgs.jq pkgs.util-linux mango drawer ];
    text = builtins.readFile ./scripts/close.sh;
  };

  rotation = pkgs.writeShellApplication {
    name = "obunny-rotation";
    runtimeInputs = [ pkgs.iio-sensor-proxy pkgs.wlr-randr pkgs.coreutils ];
    text = builtins.readFile ./scripts/rotation.sh;
  };

  lock = pkgs.writeShellApplication {
    name = "obunny-lock";
    runtimeInputs = [
      pkgs.gtklock
      pkgs.dbus
      pkgs.systemd
    ];
    text = ''
      session_id="''${XDG_SESSION_ID:-}"
      if [ -n "$session_id" ]; then
        dbus-send --system --dest=org.freedesktop.login1 \
          "/org/freedesktop/login1/session/$session_id" \
          org.freedesktop.login1.Session.SetLockedHint boolean:true >/dev/null 2>&1 || true
        trap 'dbus-send --system --dest=org.freedesktop.login1 "/org/freedesktop/login1/session/$session_id" org.freedesktop.login1.Session.SetLockedHint boolean:false >/dev/null 2>&1 || true' EXIT
      fi
      exec gtklock
    '';
  };

  powerMenu = pkgs.writeShellApplication {
    name = "obunny-power-menu";
    runtimeInputs = [ pkgs.coreutils wlogout ];
    text = ''
      pidfile="''${XDG_RUNTIME_DIR:-/tmp}/obunny-power.pid"
      if [ -f "$pidfile" ]; then
        pid="$(cat "$pidfile")"
        if kill -0 "$pid" 2>/dev/null; then
          kill "$pid"
          rm -f "$pidfile"
          exit 0
        fi
        rm -f "$pidfile"
      fi
      wlogout --column-spacing 24 --row-spacing 24 "$@" &
      pid=$!
      printf '%s\n' "$pid" > "$pidfile"
      trap 'rm -f "$pidfile"' EXIT
      wait "$pid"
    '';
  };
}
