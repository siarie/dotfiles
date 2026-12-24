#!/usr/bin/env sh

export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=river

dinitctl --user setenv XDG_SESSION_TYPE XDG_CURRENT_DESKTOP
trap 'dinitctl --user stop desktop' EXIT INT TERM HUP

timestamp="$(date +%F-%R)"

exec river -log-level debug -c cow.sh > /tmp/river-cow-${timestamp}.log 2>&1
