# Voidvim

Voidvim is a personal Neovim configuration built for performance, aesthetics, and productivity. It uses `lazy.nvim` for plugin management and features a customized `elflord` color scheme.

## Prerequisites

Before installing Voidvim, ensure you have the following dependencies installed on your system:

- **Neovim** (>= 0.9.0 recommended)
- **Git**
- **A Nerd Font** (optional but highly recommended for icons)
- **Ripgrep** (for fuzzy finding text)
- **fd** (for fuzzy finding files)
- **C Compiler** (like `gcc`, for building Treesitter parsers)

## Installation

You can install Voidvim using the provided `setup.sh` script, which will remove your existing Neovim configuration and clone this repository directly into `~/.config/nvim`.

1. Download and run the setup script:
   ```bash
   bash <(curl -s https://raw.githubusercontent.com/amrxtgh/Voidvim/main/setup.sh)
   ```

2. Start Neovim:
   ```bash
   nvim
   ```
   `lazy.nvim` will automatically bootstrap itself and install all configured plugins on the first launch.

## Manual Installation

If you prefer to install it manually without using the setup script:

```bash
# 1. Remove existing configuration
rm -rf ~/.config/nvim

# 2. Clone the repository directly to your Neovim config directory
git clone https://github.com/amrxtgh/Voidvim.git ~/.config/nvim

# 3. Start Neovim
nvim
```

## Structure

The configuration is organized as follows:

- `init.lua`: Entry point, sets up core modules.
- `lua/amrxtgh/`:
  - `init.lua`: Core module initialization.
  - `lazy_init.lua`: `lazy.nvim` bootstrap and configuration.
  - `set.lua`: General Neovim options and settings.
  - `remap.lua`: Keybindings and mappings.
  - `statusline.lua`: Custom statusline configuration.
  - `lazy/`: Plugin specifications for `lazy.nvim`.
- `colors/`: Custom colorschemes (e.g., `elflord_custom`).
