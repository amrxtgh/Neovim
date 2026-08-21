#!/bin/bash

# A setup script to install Voidvim

set -e

NVIM_DIR="$HOME/.config/nvim"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 Starting Voidvim setup..."

if [ -d "$NVIM_DIR" ] || [ -L "$NVIM_DIR" ]; then
  echo "Removing existing Neovim configuration at $NVIM_DIR..."
  rm -rf "$NVIM_DIR"
fi

echo "🔗 Symlinking $REPO_DIR to $NVIM_DIR"
mkdir -p "$(dirname "$NVIM_DIR")"
ln -sf "$REPO_DIR" "$NVIM_DIR"

echo "✅ Setup complete! You can now start Neovim by typing 'nvim'."
echo "Dependencies like lazy.nvim and plugins will be installed automatically on first launch."
