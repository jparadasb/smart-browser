#!/bin/bash

set -e

CONFIG_DIR="$HOME/.config/smart-browser"
CONFIG_FILE="$CONFIG_DIR/rules.json"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DESKTOP_FILE="$HOME/.local/share/applications/smart-browser.desktop"
SCRIPT_PATH="$SCRIPT_DIR/smart-browser.sh"
EXAMPLE_CONFIG="$SCRIPT_DIR/rules.json.example"

echo "🔧 Creating config directory at $CONFIG_DIR..."
mkdir -p "$CONFIG_DIR"

if [[ ! -f "$CONFIG_FILE" ]]; then
  if [[ -f "$EXAMPLE_CONFIG" ]]; then
    echo "📋 Copying example config to $CONFIG_FILE..."
    cp "$EXAMPLE_CONFIG" "$CONFIG_FILE"
  else
    echo "❌ rules.json.example not found in $SCRIPT_DIR. Aborting."
    exit 1
  fi
else
  echo "⚠️ Config already exists at $CONFIG_FILE. Skipping copy."
fi

echo "📝 Creating .desktop entry at $DESKTOP_FILE..."

mkdir -p "$(dirname "$DESKTOP_FILE")"

cat > "$DESKTOP_FILE" <<EOF
[Desktop Entry]
Name=Smart Browser
Exec=${SCRIPT_PATH} %u
Type=Application
Terminal=false
Categories=Network;WebBrowser;
MimeType=x-scheme-handler/http;x-scheme-handler/https;
EOF

