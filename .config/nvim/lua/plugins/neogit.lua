-- ==========================================================================
-- Neogit
-- ==========================================================================
local neogit = SafeRequire('neogit')
if neogit then
  neogit.setup({
    integrations = {
      diffview = false,
      fzf_lua = true,
    },
  })
end

local map = vim.keymap.set
map('n', '<leader>gg', function() require('neogit').open() end, { desc = 'Open Neogit' })
map('n', '<leader>gs', function() require('neogit').open() end, { desc = 'Neogit status' })
map('n', '<leader>gc', function() require('neogit').open({ 'commit' }) end, { desc = 'Neogit commit' })
map('n', '<leader>gp', function() require('neogit').open({ 'push' }) end, { desc = 'Neogit push' })
map('n', '<leader>gl', function() require('neogit').open({ 'pull' }) end, { desc = 'Neogit pull' })
map('n', '<leader>gb', function() require('neogit').open({ 'branch' }) end, { desc = 'Neogit branch' })
map('n', '<leader>gL', function() require('neogit').open({ 'log' }) end, { desc = 'Neogit log' })
