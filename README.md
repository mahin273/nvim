# 404 — Neovim (LazyVim) Config

My Neovim configuration built on **LazyVim** with a **Kanagawa (Wave)** + craftzdog-inspired UI, custom **`404`** dashboard, and **Antigravity CLI (`agy`)** integration.

## Features
- **Theme:** Official `rebelot/kanagawa.nvim` (`wave`) with vivid syntax overrides, italic comments/keywords, and transparent background (frosted blur in Ghostty/Hyprland)
- **Top tab bar:** `bufferline.nvim` with warm gold slanted active tab
- **Floating filename badges:** `incline.nvim` (pink active badge, slate inactive badge, file icons, `[+]` modified marker)
- **Statusline:** `lualine.nvim` with blue `NORMAL` pill, git branch, coral filename pill, diagnostics, `%`, and `line:col`
- **Inline color previews:** `nvim-highlight-colors` (hex, RGB, HSL, Tailwind)
- **Dashboard:** Custom **`404`** ASCII banner with **`Keymaps` (`k`)** option + all default LazyVim actions
- **Antigravity CLI (`agy`)** right-side split keymaps
- **Extra themes** ready to live-preview via `Space u C` (`dracula`, `monokai-pro`, `cyberdream`, `catppuccin`)

## Keymaps (`<leader>` = `Space`)

### Antigravity CLI (`agy`)
| Key | Mode | Action |
| --- | --- | --- |
| `Space a a` | Normal | Toggle `agy` in a right-side split |
| `Alt + a` | Normal / Terminal | Toggle `agy` from anywhere |
| `Space a c` | Normal | Continue last `agy` chat (`agy -c`) |
| `Space a f` | Normal | Ask `agy` about current file |
| `Space a s` | Visual | Ask `agy` about selected lines |

### Everyday Essentials
| Key | Action |
| --- | --- |
| `Space e` | Toggle Explorer sidebar (`.` = focus folder as root, `Ctrl+c` = `cd` to folder) |
| `Space f f` | Find files |
| `Space s g` | Search text (live grep) |
| `Space s k` | View/search all keymaps |
| `Space g g` | Open `lazygit` (`q` to quit) |
| `Space u C` | Live-preview & switch colorschemes |
| `Shift + h / l` | Previous / next tab |
| `Ctrl + h/j/k/l` | Move between sidebar, splits, and `agy` |
| `Space b d` | Close current buffer |
| `Space q q` | Quit Neovim |

## Setup on a New Machine
Requirements: Neovim 0.11+, `git`, `ripgrep`, `fd`, `tree-sitter-cli`, a Nerd Font (and optionally `lazygit`, `agy`, and Ghostty with `background-opacity = 0.75`).

```bash
git clone git@github.com:mahin273/nvim.git ~/.config/nvim
nvim
```
