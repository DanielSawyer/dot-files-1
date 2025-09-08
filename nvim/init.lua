vim.o.number = true
vim.o.relativenumber = true
vim.o.smartindent = true
vim.o.expandtab = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.wildmode = "longest:list"
--vim.o.cursorline = true

vim.o.wrap = true
vim.o.linebreak = true

require("config.lazy")
require("config.keymaps")

vim.o.termguicolors = true
