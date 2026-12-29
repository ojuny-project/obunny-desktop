{ lib, pkgs, mango, configLinker, extraPackages ? [ ], configPath ? "mango/obunny.toml" }:
let
  sessionScript = pkgs.writeShellApplication {
    name = "obunny-session";
    runtimeInputs = [ pkgs.coreutils configLinker mango ] ++ extraPackages;
    text = ''
      ${configLinker}/bin/obunny-config --links-only
      export WLR_RENDERER_ALLOW_SOFTWARE="''${WLR_RENDERER_ALLOW_SOFTWARE:-1}"
      export XDG_SESSION_DESKTOP="''${XDG_SESSION_DESKTOP:-obunny}"
      export XDG_CURRENT_DESKTOP="''${XDG_CURRENT_DESKTOP:-obunny}"
      exec ${mango}/bin/mango -c "''${XDG_CONFIG_HOME:-$HOME/.config}/${configPath}" "$@"
    '';
  };

  sessionPackage = (pkgs.runCommand "obunny-desktop-session" { } ''
    mkdir -p "$out/share/wayland-sessions"
    cat > "$out/share/wayland-sessions/obunny.desktop" <<EOF
    [Desktop Entry]
    Name=Obunny Desktop
    Comment=Obunny simple desktop session
    Exec=${sessionScript}/bin/obunny-session
    TryExec=${sessionScript}/bin/obunny-session
    Type=Application
    DesktopNames=obunny;mango;wlroots
    EOF
  '').overrideAttrs (old: {
    passthru = (old.passthru or { }) // {
      providedSessions = [ "obunny" ];
    };
  });
in
{
  inherit sessionScript sessionPackage;
  session = sessionPackage;
  wrapper = sessionScript;
}
