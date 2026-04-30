-- ==========================================================================
-- Undotree (native builtin)
-- ==========================================================================
vim.cmd.packadd('nvim.undotree')
vim.keymap.set('n', '<leader>u', '<cmd>Undotree<cr>', { desc = 'Undotree' })

-- ==========================================================================
-- DiffTool (native builtin)
-- ==========================================================================
vim.cmd.packadd('nvim.difftool')
vim.keymap.set('n', '<leader>gd', function()
  vim.ui.input({ prompt = 'DiffTool left path: ' }, function(left)
    if not left or left == '' then return end
    vim.ui.input({ prompt = 'DiffTool right path: ' }, function(right)
      if not right or right == '' then return end
      vim.cmd('DiffTool ' .. left .. ' ' .. right)
    end)
  end)
end, { desc = 'DiffTool (compare files/dirs)' })
