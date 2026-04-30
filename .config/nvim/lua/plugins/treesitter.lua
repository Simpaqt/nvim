-- ==========================================================================
-- Treesitter
-- ==========================================================================
vim.cmd.packadd('nvim-treesitter')
local ts_configs = SafeRequire('nvim-treesitter.configs')
if ts_configs then
  ts_configs.setup({
    ensure_installed = {
      'bash', 'c', 'cpp', 'css', 'eex', 'elixir', 'go', 'gomod', 'gosum',
      'heex', 'html', 'javascript', 'json', 'lua', 'luadoc', 'markdown',
      'markdown_inline', 'python', 'rust', 'svelte', 'toml',
      'typescript', 'tsx', 'vim', 'vimdoc', 'yaml',
    },
    highlight = { enable = false }, -- using builtin vim.treesitter.start() instead
    indent = { enable = true },
    auto_install = true,
  })
end

-- Use builtin treesitter highlighting (more reliable with vim.pack)
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('TreesitterHighlight', { clear = true }),
  callback = function(ev)
    if pcall(vim.treesitter.start, ev.buf) then
      vim.bo[ev.buf].syntax = ''
    end
  end,
})
