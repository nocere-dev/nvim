-- Personal keybindings

-- Keep local wallpaper-palette integration enabled; the public-friendly
-- default remains the active Neovim colorscheme when this option is omitted.
require("custom.plugins.new-file").setup({
    theme = {
        palette_path = "~/.config/fastfetch/themes/noctalia.jsonc",
    },
})

-- File explorer
vim.keymap.set('n', '<leader>e', '<cmd>Neotree toggle source=filesystem<CR>', {
  desc = 'Toggle file explorer',
})

-- Clear search highlighting
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', {
  desc = 'Clear search highlighting',
})

-- Quick escape from insert mode
vim.keymap.set('i', 'jk', '<Esc>', {
  desc = 'Exit insert mode',
})

-- Quick enter command mode
vim.keymap.set('n', ';', ':', { desc = 'Enter command mode' })

-- Buffer navigation (all modes)
vim.keymap.set({ 'n', 'i', 'v', 't' }, '<C-S-h>', '<Cmd>bprevious<CR>', {
    desc = 'Previous buffer',
})

vim.keymap.set({ 'n', 'i', 'v', 't' }, '<C-S-l>', '<Cmd>bnext<CR>', {
    desc = 'Next buffer',
})

vim.keymap.set('n', '<leader>x', function()
    if #vim.fn.getbufinfo({ buflisted = 1 }) == 1 then
        vim.cmd('quit')
    else
        vim.cmd('bprevious')
        vim.cmd('bdelete #')
    end
end, { desc = 'Close buffer' })

-- New file
vim.keymap.set('n', '<leader>nf', function()
    require('custom.plugins.new-file').create()
end, { desc = 'New file' })
