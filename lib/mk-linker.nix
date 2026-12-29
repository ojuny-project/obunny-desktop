{ lib, pkgs, configLinks }:
let
  linkCommands = lib.concatStrings (
    lib.mapAttrsToList (
      rel: src: ''
        link_config ${lib.escapeShellArg rel} ${lib.escapeShellArg src}
      ''
    ) configLinks
  );
in
pkgs.writeShellApplication {
  name = "obunny-config";
  runtimeInputs = [ pkgs.coreutils ];
  text = ''
    configHome="''${XDG_CONFIG_HOME:-$HOME/.config}"
    stateHome="''${XDG_STATE_HOME:-$HOME/.local/state}"

    link_config() {
      rel="$1"
      src="$2"
      target="$configHome/$rel"
      install -d -m 0755 "$(dirname "$target")"
      staging="$target.obunny-tmp.$$"
      ln -sfn "$src" "$staging"
      mv -Tf "$staging" "$target"
    }

    ${linkCommands}

    if [ "''${1:-}" = "--links-only" ]; then
      exit 0
    fi

    install -d -m 0755 "$stateHome/obunny"
  '';
}
