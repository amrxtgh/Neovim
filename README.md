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

You can install Voidvim easily by cloning the repository and running the provided `setup.sh` script, which will link the configuration to your `~/.config/nvim` directory.

1. Clone the repository:
   ```bash
   git clone https://github.com/amrxtgh/Voidvim.git ~/.Voidvim
   cd ~/.Voidvim
   ```

2. Make the setup script executable and run it:
   ```bash
   chmod +x setup.sh
   ./setup.sh
   ```

3. Start Neovim:
   ```bash
   nvim
   ```
   `lazy.nvim` will automatically bootstrap itself and install all configured plugins on the first launch.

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
