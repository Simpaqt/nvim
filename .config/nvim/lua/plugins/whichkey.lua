-- ==========================================================================
-- Which-key
-- ==========================================================================
local wk = SafeRequire('which-key')
if wk then
  wk.setup({
    preset = 'modern',
    delay = 300,
    icons = { mappings = true },
  })
  wk.add({
    { '<leader>f', group = 'Find' },
    { '<leader>b', group = 'Buffer' },
    { '<leader>w', group = 'Window' },
    { '<leader>wr', group = 'Resize' },
    { '<leader>t', group = 'Terminal' },
    { '<leader>c', group = 'Code' },
    { '<leader>g', group = 'Git' },
    { '<leader>S', group = 'Session' },
    { 'gc', group = 'Comment' },
    { 'gr', group = 'LSP (goto/refactor)' },
    { 'gra', desc = 'Code action' },
    { 'gri', desc = 'Implementation' },
    { 'grn', desc = 'Rename' },
    { 'grr', desc = 'References' },
    { 'grt', desc = 'Type definition' },
    { 'grx', desc = 'Run codelens' },
    { 'gO', desc = 'Document symbols' },
  })
end
