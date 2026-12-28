#!/bin/sh
set -eu
case "${HOME:-}" in
    /*) ;;
    *) echo 'Absolute HOME required' >&2; exit 2 ;;
esac
base="$HOME/.local/share/AgentXPortal"
entry="$HOME/.local/share/applications/AgentXPortal.desktop"
[ ! -L "$base" ] || exit 1
rm -f -- "$entry" "$base/chuanxu-desktop" "$base/Desktop.profile" "$base/opentenbase-mark.png"
if [ -d "$base" ]; then
    rmdir -- "$base" || echo 'Other files retained in installation directory.' >&2
fi
