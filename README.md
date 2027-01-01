```text
 _   _  ___  _   _______     _______ ____ _____
| | | |/ _ \| | |_   _\ \   / / ____|  _ \_   _|
| |_| | | | | |   | |  \ \ / /|  _| | | | || |
|  _  | |_| | |___| |   \ V / | |___| |_| || |
|_| |_|\___/|_____|_|    \_/  |_____|____/ |_|   .nvim
```

# Thomas Holtvedt's Neovim config

**One editor for code, notes and projects.**

![Neovim 0.12+](https://img.shields.io/badge/Neovim-0.12%2B-57A143?logo=neovim&logoColor=white)
![Based on kickstart.nvim](https://img.shields.io/badge/based%20on-kickstart.nvim-7aa2f7)
![Theme: Tokyo Night](https://img.shields.io/badge/theme-Tokyo%20Night-bb9af7)

This is my personal setup, built on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim).
Kickstart provides the solid base: LSP, Telescope, Treesitter, completion and formatting.
On top of it, I've made Neovim the front end for my Obsidian vault.

## The headline act: Obsidian without leaving Neovim

Three keys cover the day. `<leader>` is <kbd>Space</kbd>.

| Key | Opens |
| --- | --- |
| `<leader>ot` | **Today's** daily note, created from a template if it doesn't exist |
| `<leader>ow` | This **week's** todo note |
| `<leader>op` | A picker with my **active projects** |

The project picker reads each note's frontmatter and lists those that look like this:

```yaml
Type:
  - Project
Status:
  - In Progress
```

Change the status to `Parked` or `Completed` and the project drops off the list.

## What's different from kickstart

### Added

- **[obsidian.nvim](https://github.com/obsidian-nvim/obsidian.nvim)**, set up to match the Obsidian app: same
  folders, templates and file names, and it leaves my frontmatter alone.
- **The three note keymaps** above.
- **Neovide support**, using JetBrainsMono Nerd Font at 12 pt.
- **A transparent background in the terminal**, so Windows Terminal's acrylic shows through. Neovide stays solid.
- **`<leader>q` clears multicursors.** The default, `<C-l>`, is used for window navigation here. (Multicursors need Neovim 0.13.)
- **Concealed Markdown syntax**, so notes read cleanly.

### Changed

| Setting | Kickstart | Here |
| --- | --- | --- |
| Line numbers | Absolute | Relative |
| Default indent | Neovim's default (8-wide tabs) | 4 spaces, still adapting to existing files |
| Nerd Font icons | Off | On |
| Diagnostics list | `<leader>q` | `<leader>Q` |
| `lua/custom/plugins/` | Not loaded | Loaded automatically |

## Where things live

```text
init.lua                         kickstart's base, plus my option and theme changes
lua/custom/plugins/obsidian.lua  Obsidian setup and the note keymaps
after/ftplugin/markdown.lua      Markdown display
```

## Install

You need Neovim 0.12 or newer, `git`, `make`, a C compiler, `ripgrep`, `fd`, the `tree-sitter` CLI and a
[Nerd Font](https://www.nerdfonts.com/). Back up any existing config first.

**Windows (PowerShell)**

```powershell
git clone https://github.com/Thomas-Holtvedt/kickstart.nvim.git "$env:LOCALAPPDATA\nvim"
```

**Linux and macOS**

```sh
git clone https://github.com/Thomas-Holtvedt/kickstart.nvim.git "${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
```

Start `nvim` and the plugins install themselves. For platform-specific help, see
[kickstart's install guide](https://github.com/nvim-lua/kickstart.nvim#installation).

> [!NOTE]
> The vault path and folder names in `lua/custom/plugins/obsidian.lua` are mine. Change them to match your vault,
> or delete the file if you don't use Obsidian.

## Credits

Thanks to [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) and its contributors for the foundation.
Licensed under [MIT](LICENSE.md), like the original.
