# (void)vim

my neovim config. dark, fast, mine.

LazyVim-based, with a custom elflord colorscheme — deep teal bg, soft cyan text, red keywords. looks good, works better.

![theme preview](https://img.shields.io/badge/theme-elflord__refined-teal?style=flat-square) ![neovim](https://img.shields.io/badge/neovim-%3E%3D0.9.0-brightgreen?style=flat-square)

## plugins

LazyVim core (snacks picker, blink.cmp, noice, trouble, which-key, conform, treesitter, gitsigns, todo-comments, persistence, mini.*) plus the neo-tree extra, and these custom specs:

- **eyeliner.nvim** — f/f/F/T motion highlights
- **rustaceanvim** — rust things
- **undotree** — undo history
- **fugitive** — git
- **toggleterm** — terminal (+ lazygit float)

lualine, tokyonight, and catppuccin are disabled; snacks' animated scrolling is off.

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

`space` is the leader, and LazyVim's defaults apply unless overridden below.

| key | what |
|-----|------|
| `ctrl \` | toggle terminal (horizontal split) |
| `space G` | lazygit (floating terminal) |
| `space gv` | fugitive git |
| `space p` / `space P` / `space t` | in fugitive: push / pull --rebase / push -u origin |
| `space tu` | toggle undotree |
| `tab` / `shift-tab` | completion menu: next / previous (blink.cmp) |
| `esc` (in terminal) | back to normal mode |
| `gd` / `gy` / `K` / `space ca` | rust: definition / type definition / hover actions / code action |
| `space re` / `space rm` / `space rh` | rust: expand macro / memory layout / toggle inlay hints |

## structure

```
Voidvim/
├── init.lua                          # entry point, elflord_refined
├── lazyvim.json                      # LazyVim extras (neo-tree)
├── lazy-lock.json                    # pinned plugin versions
├── colors/
│   └── elflord_refined.lua           # the color scheme
└── lua/
    ├── amrxtgh/
    │   ├── lazy_init.lua             # lazy.nvim + LazyVim setup
    │   └── lazy/                     # custom plugin specs (lsp, rustacean, fugitive, toggleterm, undotree)
    └── plugins/                      # LazyVim overrides (eyeliner, blink.cmp tab-completion,
                                      # no lualine/themes, snacks scrolling off, no news alert)
```

lsp servers (via mason): lua_ls, clangd, pylsp, marksman, ts_ls.

## requires

neovim, git, a nerd font, ripgrep, fd, a c compiler (for treesitter), and lazygit for the `space G` binding.
