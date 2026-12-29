# obunny-desktop design

## Overview

`obunny-desktop` is the desktop session layer for the Obunny variant. It is a
standalone flake consumed by `obunny-template`. It owns the session, its
generated configuration, theming, session entry and `nix run` runner. It does
not own accounts, the installer, parental control, schedules or template
content.

The flake exports:
- `nixosModules.default` and `nixosModules.obunny-desktop`: the NixOS module.
- `nixosModules.obunny-desktop-options`: the shared option module.
- `packages.default` and `packages.obunny-desktop`: the `nix run` runner.

## Repository layout

- `flake.nix`: inputs, `importTree ./modules`, module and package outputs.
- `modules/flake/packages.nix`: the default runner package.
- `modules/flake/checks.nix`: flake checks and `apps.ci`.
- `modules/nixos/options.nix`: NixOS import of the shared options.
- `modules/nixos/default.nix`: NixOS entrypoint; wires stylix, packages,
  session entry, GDM, portals, polkit, MIME defaults and services.
  `obunny-desktop-base` is the same module without importing Stylix for hosts
  that already import Stylix, such as the Ojuny patch.
- `lib/obunny-options.nix`: the `desktop.obunny.*` option definitions.
- `lib/theme.nix`: semantic role table, cupcake default scheme and color
  mixing.
- `lib/apps.nix`: the basic GNOME application allowlist with categories.
- `lib/defaults/mango.nix`: mangoWM defaults.
- `lib/defaults/waybar.nix`: waybar bottom bar configuration with the clock
  and notification button.
- `lib/defaults/swaync.nix`: SwayNotificationCenter notification center and
  daemon configuration.
- `lib/to-toml.nix`: TOML renderer for mango configuration.
- `lib/mk-style.nix`: CSS generators for the bar, drawer, power menu, lock
  screen and clipboard picker.
- `lib/mk-config.nix`: generated mango, waybar, wlogout, gtklock, wofi and
  satty files and the config link map.
- `lib/mk-icons.nix`: build-time dux-icons theme generation.
- `lib/mk-drawer.nix`: nwg-drawer wrapper with an allowlist-only XDG data
  directory.
- `lib/mk-linker.nix`: `obunny-config`, which links generated files into the
  user config directory.
- `lib/mk-session.nix`: session wrapper, session desktop entry and launch
  environment.
- `lib/mk-packages.nix`: helper packages for polkit, OSK, screenshots,
  clipboard, rotation, lock screen and power menu.
- `lib/scripts/`: screenshot, clipboard and rotation scripts.
- `packages/desktop-runner/default.nix`: `nix run` runner with temporary XDG
  directories.
- `tests/`: evaluation and config checks.
- `THEME.md`: the design language.

## Configuration generation

The module builds the generated configuration from the active Stylix palette
and the option values:

- Mango: `mango/obunny.toml` rendered from `lib/defaults/mango.nix`.
  Defaults: one tag, monocle layout, zero border, zero radius and zero gaps,
  with waybar reserving the bar area. Minimal binds only: Super+Tab toggles
  overview, Super+Q closes the focused window, Super+Shift+Escape quits. No
  terminal bind.
- Waybar: `waybar/config.jsonc` and `waybar/style.css`. Bottom bar with the
  left `clock`, center `custom/overview`, `custom/drawer`, `custom/keyboard`,
  `custom/power`, `custom/screenshot` and `custom/close`, and right
  `custom/notification` button. The bar starts through mango `exec_once`.
- Notifications: `swaync/config.json` and `swaync/style.css`. SwayNC runs as
  the notification daemon and notification center, started through mango
  `exec_once`; the bar button toggles the center and toggles do not disturb on
  right click.
- Drawer: `nwg-drawer/drawer.css` and an `obunny-drawer` wrapper. The wrapper
  points `XDG_DATA_DIRS` at a generated directory containing only the
  allowlisted desktop entries, the dux-icons theme, Adwaita and hicolor. File
  search is disabled.
- Power menu: `wlogout/layout` and `wlogout/style.css`.
- Lock screen: `gtklock/config.ini` and `gtklock/style.css`. Lock runs
  `obunny-lock`.
- Clipboard: `wofi/style.css`, clipboard history through cliphist,
  wl-clipboard and wl-clip-persist, and `obunny-clipboard` for the picker.
- Screenshots: `satty/config.toml` and `obunny-screenshot` using slurp, grim
  and satty.
- OSK and rotation: `obunny-osk` runs wvkbd with palette colors and `--auto`;
  `obunny-rotation` uses iio-sensor-proxy and wlr-randr.
- Icons: `lib/mk-icons.nix` builds the `dux-icons` theme with per-app tile
  colors from the app categories, ink rings and palette glyphs.

`obunny-config` links the generated files into `~/.config`. The NixOS module
runs it as a user oneshot service and the session wrapper runs
`obunny-config --links-only` before starting mango.

## Theming

Stylix is the single color source. The module imports the Stylix NixOS module
and sets defaults: cupcake base16 scheme, light polarity, Nunito sans-serif
and serif fonts, and the generated dux-icons package as the dark and light
icon theme. The palette is read from `config.lib.stylix.colors` and passed
through the semantic role table in `lib/theme.nix`. All CSS and icon tile
colors are generated from that role table; no component hardcodes a hex.

The hero style is applied through ink outlines, hard offset shadows, rounded
radii, accent-to-paper mixes and rounded bold type. See `THEME.md`.

## NixOS module

`modules/nixos/default.nix` sets up:
- Stylix defaults and the generated icon theme.
- The `obunny` session entry through `services.displayManager.sessionPackages`
  and default session `obunny`.
- GDM enabled by default when `desktop.obunny.greeter.enable` is true and
  themed through the GDM dconf profile with the generated palette, fonts, icon
  theme and wallpaper.
- xdg-desktop-portal with wlr and gtk, wlr screencast chooser and portal
  defaults.
- Polkit enabled; the polkit agent is started by mango `exec_once`.
- XWayland, graphical desktop and the iio sensor service when rotation is
  enabled.
- Packages for the session, helpers and allowlisted applications.
- MIME defaults for directories and plain text when GNOME apps are enabled.
- The `obunny-config` user service with restart triggers for generated files.

## Runner

`packages/desktop-runner/default.nix` builds the `obunny-desktop` script for
`nix run`. It uses the same configuration generators and default GNOME
allowlist, creates temporary XDG directories, runs `obunny-config`, applies
the Mesa fallback when `/run/opengl-driver` is missing, starts the session
under `dbus-run-session`, and removes the temporary directory on exit. It does
not start GDM, per-user systemd services or portal daemons.

## Tests

`nix flake check` runs:
- `theme`: role table, cupcake palette and color mixing.
- `config`: mango TOML, waybar JSON with clock and notification button,
  SwayNC config, generated CSS and config link map.
- `apps`: GNOME allowlist categories and no terminal entries.
- `icons`: dux-icons tile JSON and palette values.

## Limits

- No terminal, package manager or system settings in the session.
- The drawer shows only allowlisted entries and disables file search.
- `nix run` starts no system services.
- Rotation needs an accelerometer and iio-sensor-proxy.
- GDM theming does not replace GNOME Shell.
