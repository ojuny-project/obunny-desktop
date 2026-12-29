# obunny-desktop options

All options live under `desktop.obunny.*`.

## Top level

- `desktop.obunny.enable` (bool, default: false): enable the Obunny desktop session module.
- `desktop.obunny.apps` (list of app entries, default: `[]`): allowlisted applications. Each entry has:
  - `package` (package): application package providing the desktop entry.
  - `desktop` (string): desktop entry file name under `share/applications`.
  - `icon` (string): icon name used by the icon theme generator.
  - `category` (one of `stop`, `session`, `learn`, `view`, `tools`, `edit`, `play`, `other`, default: `other`): semantic category color role.
- `desktop.obunny.greeter.enable` (bool, default: true): enable GDM and its themed login screen for the Obunny session. Set to `false` when another display manager or greeter is used.
- `desktop.obunny.stylix.enable` (bool, default: true): apply the Obunny Stylix defaults for palette, wallpaper, fonts and icons with override priority, so the Obunny theme wins over host Stylix values while enabled. Set to `false` when the host or an extra-session patch owns the Stylix theme.
- `desktop.obunny.gnomeApps.enable` (bool, default: true): add the basic GNOME application set to the allowlist: Nautilus, GNOME Text Editor, GNOME Calculator, Evince, Eye of GNOME, Totem and GNOME Music, and install MIME defaults for directories and plain text.

## Waybar

- `desktop.obunny.waybar.enable` (bool, default: true): start the bottom waybar. It carries the clock on the left, the overview, app drawer, power menu, screenshot and close application buttons in the center, and the notification button on the right.

## Notifications

- `desktop.obunny.notifications.enable` (bool, default: true): start SwayNotificationCenter as the notification daemon and notification center with the generated palette style, and show the notification button on the right side of the bar.

## Drawer

- `desktop.obunny.drawer.enable` (bool, default: true): enable the app drawer helper.
- `desktop.obunny.drawer.columns` (positive int, default: 6): icon columns in nwg-drawer.
- `desktop.obunny.drawer.iconSize` (positive int, default: 64): icon size in pixels in nwg-drawer.

## Session helpers

- `desktop.obunny.powerMenu.enable` (bool, default: true): enable the power menu button and wlogout configuration.
- `desktop.obunny.lock.enable` (bool, default: true): enable the lock screen configuration and `obunny-lock`.
- `desktop.obunny.screenshot.enable` (bool, default: true): enable `obunny-screenshot` and the satty configuration.
- `desktop.obunny.clipboard.enable` (bool, default: true): enable cliphist watchers, `obunny-clipboard` and the wofi picker style.
- `desktop.obunny.osk.enable` (bool, default: true): start `obunny-osk` with wvkbd and palette colors.
- `desktop.obunny.rotation.enable` (bool, default: true): start `obunny-rotation` and enable `hardware.sensor.iio`.
- `desktop.obunny.rotation.outputs` (list of string, default: `[]`): output names passed to `obunny-rotation`. Empty detects outputs from `wlr-randr`.

## Non-options set by the module

- Stylix is enabled with the `cupcake` base16 scheme, light polarity and Nunito fonts by default when `desktop.obunny.stylix.enable` is true; enabling it overrides host Stylix values, and disabling it leaves the host theme in control.
- The GDM session entry is `obunny`; GDM is enabled by default and controlled by `desktop.obunny.greeter.enable`.
- Portals use wlr and gtk, and polkit is enabled by default.
