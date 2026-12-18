-- ========================================================
-- General options
-- ========================================================
-- Enable faster startup by caching compiled Lua modules
vim.loader.enable()

-- ruler and numbers
vim.opt.ruler = true
vim.opt.number = true
vim.opt.relativenumber = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 6

-- tab config
vim.opt.tabstop = 4         -- largura do tab
vim.opt.shiftwidth = 4      -- espaços para identação automática
vim.opt.softtabstop = 4     -- espaços ao pressionar TAB
vim.opt.expandtab = true    -- tab vira espaço

-- searching
vim.opt.ignorecase = true   -- ignora o case se buscar por tudo minúsculo
vim.opt.smartcase = true    -- não ignora o case se tiver letra maiúscula na busca

-- configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true   -- help (K) aparece na parte inferior

-- Sync clipboard between OS and Neovim.
-- Schedule the setting after `UiEnter` because it can increase startup-time.
-- Remove this option if you want your OS clipboard to remain independent.
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)


-- ========================================================
-- keymaps
-- ========================================================
-- Set <space> as the leader key
-- See `:help mapleader`
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- vim.keymap.set(modo, tecla, acao, opcoes)
vim.keymap.set("n", "<Esc>", ":nohl<CR>", { desc = "clear search highlight" })

-- save document (Ctrl+s)
vim.keymap.set({'n', 'i', 'v'}, '<C-s>', '<cmd>w<CR>', { desc = 'save document' })

-- save and quit document (Ctrl+s s)
vim.keymap.set({'n', 'i', 'v'}, '<C-s><C-s>', '<cmd>wq<CR>', { desc = 'save document and quit' })

-- move lines on visual mode
vim.keymap.set('v', '<A-k>', ":m '<-2<CR>gv=gv", { desc = 'move lines up' })
vim.keymap.set('v', '<A-j>', ":m '<+1<CR>gv=gv", { desc = 'move lines down' })

-- search with centered cursor
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'Next search result cursor centered' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'Previous search result cursor centered' })

-- native undotree
vim.keymap.set('n', '<leader>u', function()
    vim.cmd.packadd('nvim.undotree')
    require('undotree').open()
end, { desc = 'Toggle Bultin Undotree' })
