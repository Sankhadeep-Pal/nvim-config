# ⚡ Neovim Configuration

A clean, blazing-fast, and modern Neovim setup built with **Lua** and **Lazy.nvim**, tailored for low-level systems programming (C, C++, Rust, Assembly) as well as Python and general software development.

New to Vim? Checkout [Vim Motion](./assets/Vim_lesson.txt)

---

## 📸 Screenshots

![Dashboard View](./assets/Screenshot1.png)

<table>
    <tr>
        <td>
            <img src="./assets/Screenshot2.png" alt="Editor & LSP" />
        </td>
        <td>
            <img src="./assets/Screenshot3.png" alt="Terminal & Menus" />
        </td>
    </tr>
    <tr>
        <td>
            <img src="./assets/Screenshot4.png" alt="Terminal" />
        </td>
        <td>
            <img src="./assets/Screenshot5.png" alt="Telescope" />
        </td>
    </tr>
</table>

---

## ✨ Features

- **Package Management:** Powered by [lazy.nvim](https://github.com/folke/lazy.nvim) with aggressive lazy-loading (~34ms average startup time).
- **Startup Dashboard:** Two-pane startup screen powered by [snacks.nvim](https://github.com/folke/snacks.nvim) featuring a custom ASCII header, quick keys, recent files, and a terminal-rendered `chafa` artwork pane (`~/.config/nvim/assets/mimikyu.jpg`).
- **Language Server Protocol (LSP):** Native Neovim 0.11+ LSP integration with [Mason](https://github.com/williamboman/mason.nvim) for seamless language server management (`clangd`, `rust-analyzer`, `gopls`, `pyright`, `ts_ls`, `html`, `cssls`, `sqlls`, `lua_ls`, `jdtls`).
- **Python Tooling:** First-class Python support via `pyright` (type checking & analysis), `ruff` (linting, auto-fixing & import sorting), and `black` (formatting).
- **Silent Code Intelligence:** Custom asynchronous LSP hover handler that silently drops empty API requests, preventing UI bloat while parsing C/C++ memory addresses, plus automatic `CursorHold` diagnostics/hover previews and `CursorHoldI` signature help.
- **Diagnostics & Loclist Management:** Error-focused and full-buffer location lists that dynamically sync as diagnostics change, alongside quickfix workspace diagnostics.
- **Minimalist Status:** Zero-distraction background LSP tracking using [fidget.nvim](https://github.com/j-hui/fidget.nvim).
- **Fuzzy Finding:** Deep project navigation, grep searching, and visual LSP menus powered by [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) (with `telescope-fzf-native.nvim` and `telescope-frecency.nvim`).
- **Rapid Context Switching:** Instant, dynamic keystroke jumping between active workbench files using [harpoon 2](https://github.com/ThePrimeagen/harpoon) with auto-updating file names.
- **Syntax & Parsing:** Advanced syntax highlighting, indentation, and incremental selection via [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter).
- **Formatting:** Automated format-on-save and manual formatting via [conform.nvim](https://github.com/stevearc/conform.nvim) with global **4-space indentation** overrides across CLI formatters (`clang-format`, `stylua`, `prettier`, `rustfmt`, `sql_formatter`, `google-java-format`, `ruff`, `black`).
- **Buffer & Status Line:** Pinned global statusline with [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) and clickable tabs via [bufferline.nvim](https://github.com/akinsho/bufferline.nvim).
- **File Management:** Directory-aware lazy-loaded [oil.nvim](https://github.com/stevearc/oil.nvim) explorer with trash support and LSP file operations.
- **Embedded Terminal & Git:** Floating and split terminal management with [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim), observe git changes in real time with [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim), [oil-git-status.nvim](https://github.com/refractalize/oil-git-status.nvim) and natively supporting tokenless GitHub CLI (`gh`) authentication.
- **Autocomplete & Snippets:** Lightning-fast, Rust-powered intelligent completion using [blink.cmp](https://github.com/Saghen/blink.cmp) and [LuaSnip](https://github.com/L3MON4D3/LuaSnip), extended with project-wide text completion via [blink-ripgrep.nvim](https://github.com/mikavilpas/blink-ripgrep.nvim) (anchored at the `.git` root or current working directory).
- **Theme:** Minimal and high-contrast [Catppuccin](https://github.com/catppuccin/nvim).

---

## 📂 Project Structure

    ~/.config/nvim/
    ├── init.lua
    ├── assets/
    │   └── mimikyu.jpg       # Artwork rendered by chafa on the dashboard
    └── lua/
        ├── config/
        │   ├── autocmds.lua     # Global autocommands
        │   ├── keymaps.lua      # Core keybindings
        │   ├── lazy.lua         # Lazy.nvim bootstrapping
        │   └── options.lua      # Editor settings (indentation, cmdheight, mouse, etc.)
        └── plugins/
            ├── autoPairs.lua    # Automatic bracket/quote closing
            ├── bufferLine.lua   # Buffer tabs and click actions
            ├── completion.lua   # blink.cmp + blink-ripgrep autocompletion engine
            ├── dashboard.lua    # Startup dashboard (snacks.nvim + chafa terminal pane)
            ├── fileManager.lua  # Oil.nvim file manager (directory-aware lazy load)
            ├── formatting.lua   # conform.nvim formatting (global 4-space rules)
            ├── functionLine.lua # Scope lines & sticky context
            ├── gitGutter.lua    # Visual indication of git status for each line.
            ├── harpoon.lua      # Harpoon 2 rapid file switching (key-triggered)
            ├── icon.lua         # Mini.icons / devicons
            ├── lsp.lua          # Native LSP configurations, loclist sync & auto-hovers
            ├── luaLine.lua      # Pinned global statusline & showcmd
            ├── mason.lua        # LSP, Linter & Formatter installer (cmd-triggered)
            ├── notification.lua # Minimal Fidget UI tracking
            ├── smartColumn.lua  # Auto hide for vertical column of neovim
            ├── snippets.lua     # Snippet expansion engine
            ├── telescope.lua    # Fuzzy finder, fzf-native & frecency (cmd/key-triggered)
            ├── terminal.lua     # ToggleTerm configuration
            ├── theme.lua        # Theme setup (Catppuccin)
            ├── treesitter.lua   # Treesitter grammar parsers
            └── whichKey.lua     # Keybinding menu & spell helpers

---

## 📋 Prerequisites

- **Neovim** >= `v0.10.0` (Recommended: `v0.11+`)
- **Git** & **GitHub CLI (`gh`)** (For seamless terminal authentication)
- A **[Nerd Font](https://www.nerdfonts.com/)** (e.g., JetBrains Mono Nerd Font, FiraCode Nerd Font)
- **C/C++ Compiler Toolchain** (`gcc`, `clang`, `make`)
- **Build EAR (`bear`)** or **CMake** (For generating `compile_commands.json` for `clangd`)
- **Node.js** & **npm** (Required by Mason for specific LSPs/formatters)
- **Ripgrep** (`rg`) (Required for Telescope text searching & `blink-ripgrep` completions)
- **Chafa** (`chafa`) (Required for rendering the `snacks.nvim` dashboard artwork pane)

---

## 🚀 Installation

1.  **Back up your existing configuration (optional):**

    ```bash
    mv ~/.config/nvim ~/.config/nvim.backup
    mv ~/.local/share/nvim ~/.local/share/nvim.backup
    mv ~/.local/state/nvim ~/.local/state/nvim.backup
    mv ~/.cache/nvim ~/.cache/nvim.backup
    ```

2.  **Clone this repository:**

    ```bash
    git clone [https://github.com/Sankhadeep-Pal/nvim-config.git](https://github.com/Sankhadeep-Pal/nvim-config.git) ~/.config/nvim
    ```

3.  **Authenticate GitHub CLI (Optional but recommended):**

    ```bash
    gh auth login
    ```

4.  **Launch Neovim:**
    ```bash
    nvim
    ```
    _Lazy.nvim will automatically bootstrap and install all configured plugins on the first run._

---

## ⌨️ Key Bindings Overview

_The leader key is mapped to `Space`._

**Core & Navigation**

| Key                | Action                       |
| :----------------- | :--------------------------- |
| `<leader>e`        | Open File Explorer (Oil)     |
| `<leader>E`        | Open Floating Explorer (Oil) |
| `<Tab>`            | Switch to Next Buffer        |
| `<S-Tab>`          | Switch to Previous Buffer    |
| `<leader>x`        | Close Current Buffer         |
| `<C-f>`            | Format Buffer (Conform)      |
| `<C-/>` or `<C-_>` | Toggle Line Comment          |

**Telescope (Search & Find)**

| Key          | Action                             |
| :----------- | :--------------------------------- |
| `<leader>ff` | Find Files                         |
| `<leader>fg` | Live Grep (Search Text in Project) |
| `<leader>fb` | Buffers                            |
| `<leader>fw` | Grep Word Under Cursor             |
| `<leader>fr` | Recent Files                       |
| `<leader>fz` | Fuzzy Find in Current Buffer       |
| `<leader>fh` | Help Tags                          |

**Harpoon (Rapid Workbench)**

| Key            | Action                      |
| :------------- | :-------------------------- |
| `<leader>a`    | Add Current File to Harpoon |
| `<C-e>`        | Toggle Harpoon Quick Menu   |
| `<leader>h1`   | Jump to Harpoon File 1      |
| `<leader>h2`   | Jump to Harpoon File 2      |
| `<leader>h3`   | Jump to Harpoon File 3      |
| `<leader>h4`   | Jump to Harpoon File 4      |
| `<leader>h5`   | Jump to Harpoon File 5      |
| `<leader>h6–9` | Jump to Harpoon Files 6–9   |

**LSP & Code Intelligence**

| Key          | Action                            |
| :----------- | :-------------------------------- |
| `gd`         | Go to Definition                  |
| `gD`         | Go to Declaration                 |
| `gr`         | Find References                   |
| `gi`         | Go to Implementation              |
| `K`          | Hover Documentation               |
| `<leader>ds` | Document Symbols (Telescope)      |
| `<leader>ws` | Workspace Symbols (Telescope)     |
| `<leader>ca` | Code Action                       |
| `<leader>rn` | Rename Symbol                     |
| `[d` / `]d`  | Previous / Next Diagnostic        |
| `<leader>de` | Next Error                        |
| `<leader>dE` | Previous Error                    |
| `<leader>dl` | Open / Refresh Error Loclist      |
| `<leader>dL` | All Buffer Diagnostics to Loclist |
| `<leader>dx` | Close Loclist                     |
| `<leader>dq` | Workspace Diagnostics to Quickfix |

**Terminal & Tools**

| Key          | Action                              |
| :----------- | :---------------------------------- |
| `<leader>t`  | Toggle Floating Terminal            |
| `<leader>th` | Toggle Horizontal Terminal          |
| `<leader>tv` | Toggle Vertical Terminal            |
| `<leader>s`  | Spell Suggestions & Dictionary Menu |
