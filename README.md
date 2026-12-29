# obunny-desktop

Obunny Desktop is the desktop session layer for Obunny. It packages a simple
mangoWM session with a waybar bottom bar, an allowlisted app drawer, a
notification center, a power menu, a lock screen, screenshots, clipboard
history, on-screen keyboard and rotation. It exports a NixOS module for use by
`obunny-template` and a default package runnable with `nix run`.

Status: untested. The flake, module, runner, theme and generated configuration
exist, but no end-to-end install is recorded.

## Requirements

- Nix with flakes enabled.
- NixOS for the module, or a Wayland session for `nix run`.
- MangoWM, waybar, swaynotificationcenter, nwg-drawer, dux-icons, stylix,
  wvkbd, iio-sensor-proxy, gtklock, wlogout, wofi, cliphist, wl-clipboard,
  wl-clip-persist, grim, slurp, satty and polkit-gnome from nixpkgs.
- No terminal is installed or bound in the session.

## Run without installing

```sh
nix run github:ojuny-project/obunny-desktop
```

The runner creates temporary `XDG_CONFIG_HOME`, `XDG_STATE_HOME`,
`XDG_CACHE_HOME`, `XDG_DATA_HOME` and `XDG_RUNTIME_DIR` directories, links the
generated configuration, falls back to bundled Mesa drivers when
`/run/opengl-driver` is absent, and starts the session under `dbus-run-session`.
The temporary directories are removed when the session exits.

## Install on NixOS

Add the flake input and the NixOS module:

```nix
{
  inputs.obunny-desktop.url = "github:ojuny-project/obunny-desktop";

  outputs = { nixpkgs, obunny-desktop, ... }: {
    nixosConfigurations.family = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        obunny-desktop.nixosModules.default
        {
          desktop.obunny.enable = true;
        }
      ];
    };
  };
}
```

Rebuild the host. The module registers the `obunny` Wayland session, enables
GDM with the themed login screen by default (set
`desktop.obunny.greeter.enable = false` to use another display manager), wires
portals and polkit, and installs the session packages.

## Configure

Options live under `desktop.obunny.*`. The module defaults:
- Stylix enabled with the `cupcake` base16 scheme, Nunito fonts and the
  `dux-icons` icon theme.
- The basic GNOME application set on the allowlist.
- The waybar with clock, app drawer, notification center, power menu, lock
  screen, screenshot, clipboard, on-screen keyboard and rotation enabled.
- GDM and its themed login screen enabled; disable with
  `desktop.obunny.greeter.enable = false`.
- The `obunny` session as the default session.

Example with extra allowlisted applications:

```nix
{
  desktop.obunny = {
    enable = true;
    apps = [
      {
        package = pkgs.firefox;
        desktop = "firefox.desktop";
        icon = "firefox";
        category = "view";
      }
    ];
    gnomeApps.enable = true;
    drawer.columns = 6;
    drawer.iconSize = 64;
  };
}
```

Every option and its default is in [options.md](options.md).

## Theme

The visual language is defined in [THEME.md](THEME.md). Colors come from the
Stylix base16 palette with the semantic `stop`, `session`, `learn`, `view`,
`tools`, `edit`, `play` and `other` roles. The default scheme is `cupcake`.
The design is based on the Obunny hero page: ink outlines, hard offset shadows,
rounded surfaces, pastel accent fills and rounded bold type.

## Limits

- The session has no terminal, no package manager and no system settings.
- The app drawer lists only the allowlisted desktop entries; file search is
  disabled.
- `nix run` does not start system services such as GDM, portals or polkit
  services. It starts the compositor, bar and session helpers only.
- Auto-rotation does nothing on a machine without an accelerometer.
- The on-screen keyboard uses `wvkbd --auto`; it depends on the compositor's
  input-method support.
- GDM theming is applied through the GDM dconf profile and system GTK/icon
  themes; GNOME Shell itself is not replaced.

## Documentation

- [THEME.md](THEME.md): the design language, semantic color roles and hero
  styling rules.
- [DESIGN.md](DESIGN.md): repository layout, config generation, theming and
  runner design.
- [options.md](options.md): every option and its default.
- [DRAFT.md](DRAFT.md): the original leading draft.

## License

GPL-3.0. See [LICENSE](LICENSE).
