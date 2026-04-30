-- ==========================================================================
-- Flash.nvim
-- ==========================================================================
local flash = SafeRequire('flash')
if flash then
  flash.setup({})
  local map = vim.keymap.set
  map({ 'n', 'x', 'o' }, 's', function() require('flash').jump() end, { desc = 'Flash' })
  map({ 'n', 'x', 'o' }, 'S', function() require('flash').treesitter() end, { desc = 'Flash Treesitter' })
  map('o', 'r', function() require('flash').remote() end, { desc = 'Remote Flash' })
  map({ 'o', 'x' }, 'R', function() require('flash').treesitter_search() end, { desc = 'Treesitter Search' })
  map('c', '<C-s>', function() require('flash').toggle() end, { desc = 'Toggle Flash Search' })
end
