local opt = vim.opt

-- Line Numbers & UI
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true
vim.opt.showcmd = true
vim.opt.showcmdloc = "statusline"
vim.opt.laststatus = 3
vim.opt.cmdheight = 0
vim.opt.updatetime = 250

-- Tabs & Indentation (4-space standard)
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- spelling
vim.opt.spell = true
vim.opt.spelllang = { "en_us" }

-- Search
vim.opt.incsearch = true
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Files & Undo
vim.opt.hidden = true
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true
vim.opt.undodir = vim.fn.expand("~/.local/state/nvim/undo")

-- Splits & Performance
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.updatetime = 1000
vim.opt.timeoutlen = 500

vim.opt.mouse = "a"

-- Leader Keys
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Wayland Clipboard Bridge
if vim.fn.executable("wl-copy") == 1 then
    vim.g.clipboard = {
        name = "wl-clipboard",
        copy = {
            ["+"] = "wl-copy",
            ["*"] = "wl-copy",
        },
        paste = {
            ["+"] = "wl-paste --no-newline",
            ["*"] = "wl-paste --no-newline",
        },
        cache_enabled = 0,
    }
end
opt.clipboard = "unnamedplus"
