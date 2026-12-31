# Obunny desktop design language

## Purpose

All desktop styling comes from central Stylix theming. The Stylix base16
scheme is the single source of color; the default scheme is `cupcake`, and a
consumer can override it through Stylix. No component hardcodes a color. Each
component derives its colors from the active base16 keys through the semantic
roles below.

The visual language is based on the website's Obunny hero page: paper
backgrounds, ink outlines, hard offset shadows, rounded chunky surfaces,
pastel accent fills, and rounded bold type.

## Structural roles

| role | base | cupcake | use |
|---|---|---|---|
| paper | base00 | `#fbf1f2` | window, bar and panel background |
| raised | base01 | `#f2f1f4` | cards, raised surfaces, secondary buttons |
| surface | base02 | `#d8d5dd` | hover, pressed and input fill |
| muted | base03 | `#bfb9c6` | dividers, disabled controls, hints |
| secondary | base04 | `#a59daf` | secondary text and icons |
| body | base05 | `#8b8198` | body text |
| strong | base06 | `#72677e` | strong secondary text |
| ink | base07 | `#585062` | headings, borders, hard offset shadows, tile rings |

## Semantic accents

These roles give a color one broad meaning across icons, the bar, the drawer,
the power menu, the lock screen, dialogs and screenshots.

| role | base | cupcake | meaning | examples |
|---|---|---|---|---|
| stop | base08 | `#D57E85` | destructive, stop, error | close application, shutdown, quit, delete, error and critical states |
| session | base09 | `#EBB790` | session and power transitions | lock, logout, suspend, hibernate, reboot, device actions |
| learn | base0A | `#DCB16C` | learning, reference, search | learning and reference apps, search field focus, non-destructive warnings |
| view | base0B | `#A3B367` | viewing and consuming content | video player, image viewer, PDF reader, browser, music playback |
| tools | base0C | `#69A9A7` | files, system utilities, capture | file manager, settings, clipboard, screenshot, network and system tools |
| edit | base0D | `#7297B9` | editors, creation, primary interaction | text editor, drawing and notes, primary buttons, focused and selected controls |
| play | base0E | `#BB99B4` | games and entertainment | games, play and toy apps, brand and badge accents |
| other | base0F | `#BAA58C` | other, uncategorized, external | communication apps, devices and mounts, any allowlisted app without a category |

The base keys follow the tinted base16 role layout, so a different Stylix
scheme recolors every role consistently while the meanings stay fixed.

## Shape and surface

Extracted from the Obunny hero page:

- Outlines: 2.5px to 3px solid ink (base07).
- Hard offset shadows: `0 2px 0` up to `0 8px 0` in ink (base07), no blur.
  Small controls use 2px to 4px, cards and tiles 4px to 6px, large panels 7px
  to 8px.
- Corners: pills at 999px; chips at 0.85rem to 0.95rem; tiles and buttons at
  1rem; cards at 1.6rem; large containers at 1.75rem.
- Accent fills are mixed with paper (base00) rather than used at full
  saturation: brick and icon tiles 82% accent, primary button 74%, badge and
  card labels 48% to 52%, subtle rows 20%.
- Text on accent fills is ink (base07), or base00 only when a theme's polarity
  needs the light foreground.
- Small labels are uppercase, bold (800 to 900), letter-spaced and rounded.
- Typography uses a rounded sans stack matching the hero page. The desktop
  supplies Nunito (and optionally Quicksand) and falls back to the Stylix
  sans-serif font.

## Component application

### Icons

The Dux Icons theme is built at build time from the active Stylix palette and
installed as the Stylix icon theme for dark and light. It is a standalone
freedesktop theme, without DMS.

- Tile shape is `rounded` or `squircle` to match the brick and tile language.
- Tile fill is the app category accent mixed 82% with base00.
- Tile ring is ink (base07), giving the thick outline look.
- Glyph is base07 or base00 by contrast.
- Apps with a category use the matching semantic accent.
- Apps without a category use other (base0F).
- Folder and file-type icons use tools (base0C) for places and other (base0F)
  for neutral file types.

### Bar

Waybar is the bottom bar and uses the same role table for its buttons:

| control | role |
|---|---|
| clock | learn (base0A) |
| overview | view (base0B) |
| app drawer | edit (base0D) |
| power menu | session (base09) |
| screenshots | tools (base0C) |
| notification center | other (base0F) |
| close application | stop (base08) |

Buttons are rounded chips on a base00 or base01 bar, with ink outlines and
hard offset shadows. Selected or active state uses the same accent with the
stronger shadow.

### Drawer

The app drawer surface is paper (base00) or raised (base01) with ink (base07)
text and outlines. Category labels use their semantic accent with a 20% to 52%
accent fill. Tiles use the category accent, an ink ring, and the hero hard
shadow.

### Power menu

The power menu uses large rounded buttons with ink outlines and hard offset
shadows. Lock, logout, suspend, hibernate and reboot use session (base09).
Shutdown uses stop (base08).

### Lock screen

The unlock card uses edit (base0D) for the primary action, stop (base08) for a
failed attempt, and the same ink outline, rounded card and hard shadow language.
The background uses the generated session wallpaper over paper (base00), and
the card, labels, entry and unlock button follow the active Stylix palette and
sans-serif font.

### Screenshots

The screenshot UI uses tools (base0C) for active tools and selection accents,
with ink (base07) outlines and base00 or base01 surfaces.

### Clipboard

The clipboard interface uses tools (base0C) for its active state and controls,
on paper or raised surfaces with ink outlines.

### Dialogs and notifications

- Errors and destructive confirmations use stop (base08).
- Warnings use learn (base0A).
- Primary actions and selection use edit (base0D).
- Notification surfaces use base01 with ink text; critical notifications use
  stop (base08) for their border and accent, and low notifications use learn
  (base0A).
- The notification center panel uses paper (base00) with ink outlines, hard
  offset shadows and edit (base0D) primary controls.

### GTK and system surfaces

GTK apps, polkit dialogs and portal file choosers inherit the Stylix GTK theme,
fonts and icon theme, with the same rounded corners, ink outlines where
controllable, and semantic accent roles.

## Implementation

- One Nix role table maps role names to base keys; CSS generators, dux-icons
  `--tiles` JSON, waybar classes and menu button styles all read it.
- The Stylix base16 palette provides the hex values. The reference values in
  this document are cupcake and are not hardcoded in components.
- Accent mixing is computed from the active palette, so theme changes update
  every generated file.
- Dux Icons `--tiles` JSON is generated from the allowlisted app entries:
  category to tile color, ink ring, and glyph color. Its output plus the
  Stylix icon settings make the same icon theme available to GTK, Qt and KDE
  apps.
