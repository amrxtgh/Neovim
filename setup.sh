#!/bin/bash
set -e

REPO_URL="https://github.com/amrxtgh/Neovim.git"
CONFIG_DIR="$HOME/.config/nvim"

if [ -d "$CONFIG_DIR" ]; then
    read -p "Existing Neovim config found at $CONFIG_DIR. Remove it and continue? [y/N] " confirm
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        echo "Aborted."
        exit 1
    fi
fi

rm -rf "$CONFIG_DIR"
git clone --depth 1 "$REPO_URL" "$CONFIG_DIR"

# Config files live in the Voidvim/ subdirectory of the repo
mv "$CONFIG_DIR"/Voidvim/* "$CONFIG_DIR"/
rm -rf "$CONFIG_DIR/Voidvim" "$CONFIG_DIR/README.md" "$CONFIG_DIR/setup.sh"

echo "Voidvim setup complete!"
