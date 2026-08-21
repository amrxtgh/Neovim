#!/bin/bash

# A setup script to install Voidvim

set -e

# Define directories
NVIM_DIR="$HOME/.config/nvim"
NVIM_SHARE_DIR="$HOME/.local/share/nvim"
NVIM_STATE_DIR="$HOME/.local/state/nvim"
NVIM_CACHE_DIR="$HOME/.cache/nvim"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 Starting Voidvim setup..."

# Backup existing Neovim configs
backup_if_exists() {
  local dir=$1
  if [ -d "$dir" ] || [ -L "$dir" ]; then
    local backup_dir="${dir}.bak.$(date +%Y%m%d_%H%M%S)"
    echo "📦 Backing up existing $dir to $backup_dir"
    mv "$dir" "$backup_dir"
  fi
}

echo "Checking for existing Neovim installations..."
backup_if_exists "$NVIM_DIR"
backup_if_exists "$NVIM_SHARE_DIR"
backup_if_exists "$NVIM_STATE_DIR"
backup_if_exists "$NVIM_CACHE_DIR"

# Create symlink
echo "🔗 Symlinking $REPO_DIR to $NVIM_DIR"
mkdir -p "$(dirname "$NVIM_DIR")"
ln -s "$REPO_DIR" "$NVIM_DIR"

echo "✅ Setup complete! You can now start Neovim by typing 'nvim'."
echo "Dependencies like lazy.nvim and plugins will be installed automatically on first launch."
