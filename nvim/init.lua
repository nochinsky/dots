-- Minimal Neovim config. Colors come from Noctalia: the `neovim` community
-- template writes lua/matugen.lua from the wallpaper palette and sends
-- SIGUSR1 to running instances so they re-theme live.

vim.o.termguicolors = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.cursorline = true
vim.o.mouse = "a"
vim.o.clipboard = "unnamedplus"
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.undofile = true
vim.o.laststatus = 3
vim.o.fillchars = "eob: "

-- Native package manager (Neovim 0.12+); no plugin manager needed.
vim.pack.add({ "https://github.com/RRethy/base16-nvim" })

-- Noctalia's hook looks for this exact line and appends it if missing.
local ok, matugen = pcall(require, 'matugen')
if ok then matugen.setup() end
