-- Minimal Neovim config, no plugins. Uses Neovim's built-in default
-- colorscheme; the background is cleared so kitty's (Noctalia's) shows through.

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

-- Let the terminal background show through, also after :colorscheme.
local function clear_bg()
  for _, g in ipairs({ "Normal", "NormalNC", "SignColumn", "EndOfBuffer" }) do
    vim.api.nvim_set_hl(0, g, { bg = "NONE", fg = vim.api.nvim_get_hl(0, { name = g }).fg })
  end
end
vim.api.nvim_create_autocmd("ColorScheme", { callback = clear_bg })
clear_bg()
