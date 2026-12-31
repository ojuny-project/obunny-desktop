{ lib, pkgs, apps, userApps ? { }, duxIconsTheme, drawerCssFile, columns, iconSize, palette }:
let
  nwgDrawer = pkgs.nwg-drawer.overrideAttrs (old: {
    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.python3 ];
    postPatch = (old.postPatch or "") + ''
      python3 ${./nwg-drawer-patch.py}
    '';
  });

  bucketFor = category: {
    view = "AudioVideo";
    edit = "Development";
    learn = "Office";
    tools = "Utility";
    play = "Game";
    session = "System";
    stop = "Graphics";
    other = "Other";
  }.${category};

  ink = palette.color "base07";

  tile = role: body: ''
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">
      <rect x="4" y="4" width="56" height="56" rx="16" fill="${palette.fill role 52}" stroke="${ink}" stroke-width="4"/>
      ${body}
    </svg>
  '';

  categoryData = {
    utility = {
      label = "Tools";
      icon = "obunny-category-utility";
      svg = tile "tools" ''
        <rect x="18" y="29" width="28" height="10" rx="5" fill="${ink}"/>
        <circle cx="44" cy="34" r="9" fill="${palette.color "base00"}" stroke="${ink}" stroke-width="5"/>
      '';
    };
    development = {
      label = "Edit";
      icon = "obunny-category-development";
      svg = tile "edit" ''
        <path d="M20 44 L40 24 L46 30 L26 50 Z" fill="${ink}"/>
      '';
    };
    game = {
      label = "Play";
      icon = "obunny-category-game";
      svg = tile "play" ''
        <polygon points="24,18 24,46 48,32" fill="${ink}"/>
      '';
    };
    graphics = {
      label = "Stop";
      icon = "obunny-category-graphics";
      svg = tile "stop" ''
        <rect x="22" y="22" width="20" height="20" rx="4" fill="${ink}"/>
      '';
    };
    internet-and-network = {
      label = "Network";
      icon = "obunny-category-internet-and-network";
      svg = tile "other" ''
        <circle cx="22" cy="24" r="6" fill="${ink}"/>
        <circle cx="42" cy="40" r="6" fill="${ink}"/>
        <path d="M27 28 L37 36" stroke="${ink}" stroke-width="4"/>
      '';
    };
    office = {
      label = "Learn";
      icon = "obunny-category-office";
      svg = tile "learn" ''
        <rect x="18" y="20" width="28" height="24" rx="3" fill="${ink}"/>
      '';
    };
    audio-video = {
      label = "View";
      icon = "obunny-category-audio-video";
      svg = tile "view" ''
        <ellipse cx="32" cy="32" rx="18" ry="10" fill="none" stroke="${ink}" stroke-width="4"/>
        <circle cx="32" cy="32" r="5" fill="${ink}"/>
      '';
    };
    system-tools = {
      label = "Session";
      icon = "obunny-category-system-tools";
      svg = tile "session" ''
        <path d="M32 14 V30" stroke="${ink}" stroke-width="5" stroke-linecap="round"/>
        <path d="M20 24 A16 16 0 1 0 44 24" fill="none" stroke="${ink}" stroke-width="5" stroke-linecap="round"/>
      '';
    };
    other = {
      label = "Other";
      icon = "obunny-category-other";
      svg = tile "other" ''
        <circle cx="22" cy="32" r="4" fill="${ink}"/>
        <circle cx="32" cy="32" r="4" fill="${ink}"/>
        <circle cx="42" cy="32" r="4" fill="${ink}"/>
      '';
    };
  };

  mkAllowData = name: appList: pkgs.runCommand "obunny-drawer-data-${name}" { } ''
    mkdir -p "$out/share/applications" "$out/share/icons" "$out/share/gsettings-schemas" "$out/share/nwg-drawer/desktop-directories" "$out/share/icons/obunny/scalable/actions"
    cat > "$out/share/icons/obunny/index.theme" <<'EOF'
    [Icon Theme]
    Name=Obunny
    Comment=Obunny category icons
    Inherits=dux-icons,Adwaita,hicolor
    Directories=scalable/actions

    [scalable/actions]
    Size=16
    Type=Scalable
    MinSize=8
    MaxSize=512
    Context=Actions
    EOF
    ${lib.concatMapStringsSep "\n" (
      app: ''
        src="${app.package}/share/applications/${app.desktop}"
        if [ -f "$src" ]; then
          cp "$src" "$out/share/applications/${app.desktop}"
          chmod u+w "$out/share/applications/${app.desktop}"
          if grep -q '^Categories=' "$out/share/applications/${app.desktop}"; then
            sed -i 's|^Categories=.*|Categories=${bucketFor app.category};|' "$out/share/applications/${app.desktop}"
          else
            printf 'Categories=%s\n' '${bucketFor app.category};' >> "$out/share/applications/${app.desktop}"
          fi
        fi
      ''
    ) appList}
    ${lib.concatMapStringsSep "\n" (
      name:
      let
        entry = categoryData.${name};
      in
      ''
        printf '[Desktop Entry]\nName=%s\nIcon=%s\nType=Directory\n' ${lib.escapeShellArg entry.label} ${lib.escapeShellArg entry.icon} > "$out/share/nwg-drawer/desktop-directories/${name}.directory"
        printf '%s' ${lib.escapeShellArg entry.svg} > "$out/share/icons/obunny/scalable/actions/${entry.icon}.svg"
      ''
    ) (builtins.attrNames categoryData)}
    ln -s ${duxIconsTheme}/share/icons/dux-icons "$out/share/icons/dux-icons"
    ln -s ${pkgs.adwaita-icon-theme}/share/icons/Adwaita "$out/share/icons/Adwaita"
    ln -s ${pkgs.hicolor-icon-theme}/share/icons/hicolor "$out/share/icons/hicolor"
    if [ -d ${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/gsettings-desktop-schemas ]; then
      ln -s ${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/gsettings-desktop-schemas "$out/share/gsettings-schemas/gsettings-desktop-schemas"
    fi
  '';

  allowData = mkAllowData "default" apps;
  userAllowData = lib.mapAttrs (name: appList: mkAllowData name appList) userApps;
in
pkgs.writeShellApplication {
  name = "obunny-drawer";
  runtimeInputs = [
    nwgDrawer
    pkgs.coreutils
    pkgs.gtk3
    pkgs.gsettings-desktop-schemas
    pkgs.adwaita-icon-theme
    pkgs.hicolor-icon-theme
    pkgs.xdg-utils
  ];
  text = ''
    export XDG_DATA_HOME="''${XDG_STATE_HOME:-$HOME/.local/state}/nwg-drawer-home"
    mkdir -p "$XDG_DATA_HOME"
    case "$(id -un)" in
${lib.concatStringsSep "\n" (lib.mapAttrsToList (name: data: "      ${lib.escapeShellArg name}) dataDir=${lib.escapeShellArg "${data}"};;") userAllowData)}
      *) dataDir=${lib.escapeShellArg "${allowData}"};;
    esac
    export XDG_DATA_DIRS="$dataDir/share"
    export OBUNNY_DRAWER_DATA_DIR="$dataDir/share/nwg-drawer"
    exec nwg-drawer -c ${toString columns} -is ${toString iconSize} -i obunny -k -nofs -ml 16 -mr 16 -mt 16 -mb 16 "$@"
  '';
}
