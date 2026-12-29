#!/usr/bin/env bash
set -euo pipefail

dir="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$dir"
file="$dir/screenshot-$(date +%Y-%m-%d_%H-%M-%S).png"

geometry="$(slurp -b '@INK@55' -c '@INK@ff' -s '@TOOLS@33' -w 3)"
grim -g "$geometry" "$file"

if [ "${1:-}" = "--edit" ]; then
  satty --filename "$file" --output-filename "$file" --actions-on-enter save-to-file --early-exit
fi
