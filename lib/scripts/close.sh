#!/usr/bin/env bash
set -euo pipefail

power_pidfile="${XDG_RUNTIME_DIR:-/tmp}/obunny-power.pid"
if [ -f "$power_pidfile" ]; then
  power_pid="$(cat "$power_pidfile")"
  if [ -r "/proc/$power_pid/comm" ] && [ "$(cat "/proc/$power_pid/comm")" = "wlogout" ]; then
    kill "$power_pid"
    rm -f "$power_pidfile"
    exit 0
  fi
  rm -f "$power_pidfile"
fi

drawer_lock="${XDG_STATE_HOME:-$HOME/.local/state}/nwg-drawer-home/nwg-drawer/nwg-drawer.lock"
if [ -f "$drawer_lock" ]; then
  if flock -n "$drawer_lock" true 2>/dev/null; then
    rm -f "$drawer_lock"
  else
    obunny-drawer -close >/dev/null 2>&1 || true
    exit 0
  fi
fi

if mmsg get all-monitors 2>/dev/null | jq -e '[.monitors[] | .active_tags[]?] | index(0) != null' >/dev/null 2>&1; then
  mmsg dispatch leaveoverview
  exit 0
fi

mmsg dispatch killclient
