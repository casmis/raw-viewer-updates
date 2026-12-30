#!/bin/bash
# Installiert RAW-Viewer im Programme-Ordner. Danach hält sich das Programm selbst aktuell.
set -euo pipefail
APP="/Applications/RAW-Viewer.app"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
if pgrep -xq "RawViewer|RawSichter"; then echo "Bitte zuerst RAW-Viewer bzw. RAW-Sichter beenden und dann nochmals starten."; exit 1; fi
echo "Lade RAW-Viewer ..."
curl -fL --progress-bar -o "$TMP/app.zip" https://github.com/casmis/raw-viewer-updates/releases/latest/download/RawViewer-osx-Portable.zip
ditto -x -k "$TMP/app.zip" "$TMP"
rm -rf "$APP"
mv "$TMP/RAW-Viewer.app" "$APP"
open "$APP"
echo "Fertig. RAW-Viewer liegt im Programme-Ordner."
if [ -d "/Applications/RAW-Sichter.app" ]; then echo "Die alte App RAW-Sichter kannst du in den Papierkorb legen."; fi
