#!/usr/bin/env bash
set -euo pipefail

transform_for() {
  case "$1" in
    normal) printf 'normal' ;;
    left-up) printf '90' ;;
    bottom-up) printf '180' ;;
    right-up) printf '270' ;;
    *) return 1 ;;
  esac
}

outputs=("$@")
if [ "${#outputs[@]}" -eq 0 ]; then
  mapfile -t outputs < <(wlr-randr | sed -n 's/^\([^ ]*\).*/\1/p')
fi

apply_orientation() {
  local orientation="$1"
  shift
  local transform output
  transform="$(transform_for "$orientation")" || return 0
  for output in "$@"; do
    wlr-randr --output "$output" --transform "$transform" >/dev/null 2>&1 || true
  done
}

monitor-sensor --accel 2>/dev/null | while IFS= read -r line; do
  case "$line" in
    *"Has accelerometer (orientation: "*)
      orientation="${line##*Has accelerometer (orientation: }"
      orientation="${orientation%%,*}"
      orientation="${orientation%%)*}"
      apply_orientation "$orientation" "${outputs[@]}"
      ;;
    *"orientation changed: "*)
      orientation="${line##*orientation changed: }"
      orientation="${orientation%% *}"
      apply_orientation "$orientation" "${outputs[@]}"
      ;;
  esac
done
