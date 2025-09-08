-- General keymaps
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {desc = 'Goes to definition', buffer = 0})
vim.keymap.set('n', 'k', 'gk', {desc = 'Down', noremap = true})
vim.keymap.set('n', 'j', 'gj', {desc = 'Up', noremap = true})

-- FzF keymaps
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Code Actions' })

-- Oil keymaps
vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory' })

