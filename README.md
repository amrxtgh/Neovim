# (void)vim

my neovim config. dark, fast, mine.

custom elflord colorscheme — deep teal bg, cyan highlights, pink cursor. looks good, works better.

![theme preview](https://img.shields.io/badge/theme-elflord__custom-teal?style=flat-square) ![neovim](https://img.shields.io/badge/neovim-%3E%3D0.9.0-brightgreen?style=flat-square)

## plugins

- **lazy.nvim** — package manager
- **telescope** — fuzzy finder
- **neo-tree** — file explorer
- **treesitter** — syntax highlighting
- **rustacean** — rust things
- **undotree** — undo history
- **fugitive** — git
- **toggleterm** — terminal
- **gruvbox** — backup theme, just in case

## install

this repo is a submodule of [.dotfiles](https://github.com/amrxtgh/.dotfiles). clone the dotfiles and run `script.sh` to set everything up — including this config.

if you only want the neovim config:

```bash
git clone https://github.com/amrxtgh/Neovim.git ~/.config/nvim
cd ~/.config/nvim
mv Voidvim/* .
rm -rf Voidvim
```

lazy.nvim bootstraps on first launch.

## keybindings

| key | what |
|-----|------|
| `space` | leader |
| `space h` | close buffer |
| `ctrl d/u` | scroll (centered) |
| `ctrl v` | split vertical |
| `alt j/k` | resize split |
| `Esc` | clear search highlight |

system clipboard is on by default. `y` copies to it.

## structure

```
Voidvim/
├── init.lua                  # entry point
├── lua/amrxtgh/
│   ├── set.lua               # options
│   ├── remap.lua             # keybindings
│   ├── statusline.lua        # statusline
│   └── lazy/                 # plugin configs
└── colors/
    └── elflord_custom.lua    # the color scheme
```

## requires

neovim, git, a nerd font, ripgrep, fd, and a c compiler (for treesitter).
