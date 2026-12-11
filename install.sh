#!/bin/bash
# Links this repo into Plasma's plasmoid dir so edits here are live after a plasmashell restart.
PLUGIN_ID="org.kde.plasma.sleepblocker"
INSTALL_DIR="$HOME/.local/share/plasma/plasmoids/$PLUGIN_ID"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$(dirname "$INSTALL_DIR")"
rm -rf "$INSTALL_DIR"
ln -s "$SCRIPT_DIR" "$INSTALL_DIR"
echo "Linked $INSTALL_DIR -> $SCRIPT_DIR"
echo "Restart Plasma to apply changes:  kquitapp6 plasmashell && kstart plasmashell"
