#!/usr/bin/env bash
set -e

MARKER="$HOME/.vltcore-first-login-done"
[ -f "$MARKER" ] && exit 0

if command -v xfconf-query >/dev/null 2>&1; then
  xfconf-query -c xfce4-desktop \
    -p /backdrop/screen0/monitor0/workspace0/last-image \
    -s /usr/share/backgrounds/distro-custom/wallpaper-distro.jpg 2>/dev/null || true
fi

touch "$MARKER"
