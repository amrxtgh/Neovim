# (void)vim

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

You can install Voidvim using the provided `setup.sh` script, which will remove your existing Neovim configuration and automatically clone this repository directly into `~/.config/nvim` (placing the config files from the `Voidvim/` directory at the root).

1. Download and run the setup script:
   ```bash
   bash <(curl -s https://raw.githubusercontent.com/amrxtgh/Neovim/main/setup.sh)
   ```
   *(Or you can manually clone the repo and run `./setup.sh`)*

2. Start Neovim:
   ```bash
   nvim
   ```
   `lazy.nvim` will automatically bootstrap itself and install all configured plugins on the first launch.

## Structure

The configuration is organized as follows (within the `Voidvim/` directory of this repo):

- `Voidvim/init.lua`: Entry point, sets up core modules.
- `Voidvim/lua/amrxtgh/`:
  - `init.lua`: Core module initialization.
  - `lazy_init.lua`: `lazy.nvim` bootstrap and configuration.
  - `set.lua`: General Neovim options and settings.
  - `remap.lua`: Keybindings and mappings.
  - `statusline.lua`: Custom statusline configuration.
  - `lazy/`: Plugin specifications for `lazy.nvim`.
- `Voidvim/colors/`: Custom colorschemes (e.g., `elflord_custom`).
