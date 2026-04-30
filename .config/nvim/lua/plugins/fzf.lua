-- ==========================================================================
-- fzf-lua
-- ==========================================================================
local fzf = SafeRequire('fzf-lua')
if fzf then
  fzf.setup({ 'telescope' })
end

local map = vim.keymap.set
map('n', '<leader><space>', '<cmd>FzfLua files<cr>', { desc = 'Find files' })
map('n', '<leader>ff', '<cmd>FzfLua files<cr>', { desc = 'Find files' })
map('n', '<leader>fg', '<cmd>FzfLua live_grep<cr>', { desc = 'Live grep' })
map('n', '<leader>fb', '<cmd>FzfLua buffers<cr>', { desc = 'Buffers' })
map('n', '<leader>fh', '<cmd>FzfLua help_tags<cr>', { desc = 'Help tags' })
map('n', '<leader>fr', '<cmd>FzfLua oldfiles<cr>', { desc = 'Recent files' })
map('n', '<leader>fd', '<cmd>FzfLua diagnostics_workspace<cr>', { desc = 'Workspace Diagnostics' })
map('n', '<leader>fs', '<cmd>FzfLua lsp_document_symbols<cr>', { desc = 'Document symbols' })
map('n', '<leader>/', '<cmd>FzfLua grep_curbuf<cr>', { desc = 'Search in buffer' })
