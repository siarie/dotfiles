#!/usr/bin/env sh

if [ "$WAYLAND_DISPLAY" = "wayland-1" ] ; then
	dbus-update-activation-environment WAYLAND_DISPLAY DISPLAY XDG_CURRENT_DESKTOP PATH
	dinitctl --user setenv WAYLAND_DISPLAY DISPLAY
	dinitctl --user start --no-wait desktop
fi

timestamp="$(date +%F-%R)"

exec cow > /tmp/cow-${timestamp}.log 2>&1
