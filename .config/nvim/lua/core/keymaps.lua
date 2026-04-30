-- ==========================================================================
-- Keymaps
-- ==========================================================================
local map = vim.keymap.set

-- Better window navigation
map('n', '<C-h>', '<C-w>h', { desc = 'Move to left window' })
map('n', '<C-j>', '<C-w>j', { desc = 'Move to lower window' })
map('n', '<C-k>', '<C-w>k', { desc = 'Move to upper window' })
map('n', '<C-l>', '<C-w>l', { desc = 'Move to right window' })

-- Resize windows
map('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'Increase window height' })
map('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'Decrease window height' })
map('n', '<C-Left>', '<cmd>vertical resize -2<cr>', { desc = 'Decrease window width' })
map('n', '<C-Right>', '<cmd>vertical resize +2<cr>', { desc = 'Increase window width' })

-- Move lines
map('v', 'J', ":m '>+1<cr>gv=gv", { desc = 'Move selection down' })
map('v', 'K', ":m '<-2<cr>gv=gv", { desc = 'Move selection up' })

-- Better indenting
map('v', '<', '<gv')
map('v', '>', '>gv')

-- Clear search highlight
map('n', '<Esc>', '<cmd>nohlsearch<cr>', { desc = 'Clear search highlight' })

-- Save buffer
map({ 'n', 'x' }, '<C-s>', '<cmd>write<cr>', { desc = 'Save buffer' })
map('i', '<C-s>', '<Esc><cmd>write<cr>', { desc = 'Save buffer' })

-- Buffers
map('n', '<S-h>', '<cmd>bprevious<cr>', { desc = 'Previous buffer' })
map('n', '<S-l>', '<cmd>bnext<cr>', { desc = 'Next buffer' })
map('n', '<leader>bd', '<cmd>bdelete<cr>', { desc = 'Delete buffer' })
map('n', '<leader>bl', '<cmd>FzfLua buffers<cr>', { desc = 'List buffers' })
map('n', '<leader>bD', '<cmd>%bdelete|edit#|bdelete#<cr>', { desc = 'Delete all other buffers' })
map('n', '<leader>bn', '<cmd>bnext<cr>', { desc = 'Next buffer' })
map('n', '<leader>bp', '<cmd>bprevious<cr>', { desc = 'Previous buffer' })

-- Windows
map('n', '<leader>ws', '<cmd>split<cr>', { desc = 'Split horizontal' })
map('n', '<leader>wv', '<cmd>vsplit<cr>', { desc = 'Split vertical' })
map('n', '<leader>wd', '<cmd>close<cr>', { desc = 'Close window' })
map('n', '<leader>wo', '<cmd>only<cr>', { desc = 'Close other windows' })
map('n', '<leader>w=', '<C-w>=', { desc = 'Equalize windows' })
map('n', '<leader>wh', '<C-w>H', { desc = 'Move window left' })
map('n', '<leader>wj', '<C-w>J', { desc = 'Move window down' })
map('n', '<leader>wk', '<C-w>K', { desc = 'Move window up' })
map('n', '<leader>wl', '<C-w>L', { desc = 'Move window right' })

-- Resize windows
map('n', '<leader>wrh', '<cmd>vertical resize -2<cr>', { desc = 'Resize left (narrower)' })
map('n', '<leader>wrj', '<cmd>resize -2<cr>', { desc = 'Resize down (shorter)' })
map('n', '<leader>wrk', '<cmd>resize +2<cr>', { desc = 'Resize up (taller)' })
map('n', '<leader>wrl', '<cmd>vertical resize +2<cr>', { desc = 'Resize right (wider)' })

-- Terminal
map('n', '<leader>ts', '<cmd>botright split | terminal<cr>', { desc = 'Terminal below' })
map('n', '<leader>tv', '<cmd>botright vsplit | terminal<cr>', { desc = 'Terminal vertical' })
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Diagnostic navigation
map('n', '[d', vim.diagnostic.goto_prev, { desc = 'Previous diagnostic' })
map('n', ']d', vim.diagnostic.goto_next, { desc = 'Next diagnostic' })
map('n', 'K', vim.diagnostic.open_float, { desc = 'Line diagnostics' })
map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Diagnostic list' })
