#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/desktop-editor.svg" "$destination/share/icons/hicolor/scalable/apps/desktop-editor.svg"
install -Dm644 "$root/data/icons/se.danielnylander.desktop-editor.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.desktop-editor.svg"
install -Dm644 "$root/data/se.danielnylander.desktop-editor.desktop" "$destination/share/applications/se.danielnylander.desktop-editor.desktop"
