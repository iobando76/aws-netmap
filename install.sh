#!/bin/bash
set -e

INSTALL_DIR="$HOME/aws-netmap"
BIN="$HOME/.local/bin/aws-netmap"

mkdir -p "$INSTALL_DIR"
mkdir -p "$HOME/.local/bin"

cp -r . "$INSTALL_DIR"
ln -sf "$INSTALL_DIR/bin/aws-netmap" "$BIN"
chmod +x "$BIN"

echo "✔ aws-netmap installed"
echo "ℹ Ensure ~/.local/bin is in your PATH"
