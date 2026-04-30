-- ==========================================================================
-- Mason
-- ==========================================================================
local mason = SafeRequire('mason')
if mason then
  mason.setup()
  local mason_lsp = SafeRequire('mason-lspconfig')
  if mason_lsp then
    mason_lsp.setup({
      ensure_installed = {
        'lua_ls',
        'ts_ls',
        'svelte',
        'rust_analyzer',
        'gopls',
        'pyright',
        'clangd',
        'elixirls',
        'tailwindcss',
        'html',
        'cssls',
        'jsonls',
      },
    })
  end
end

-- ==========================================================================
-- LSP Keymaps (on attach)
-- ==========================================================================
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true }),
  callback = function(ev)
    local opts = function(desc) return { buffer = ev.buf, desc = desc } end

    -- Built-in 0.13 keymaps (no longer needed):
    -- gd, gD, gi->gri, gr->grr, K, <leader>ca->gra, <leader>rn->grn,
    -- <leader>D->grt, <C-k>-><C-s>

    vim.keymap.set('n', 'grk', vim.lsp.buf.hover, opts('LSP hover'))
    vim.keymap.set({ 'n', 'v' }, '<leader>cf', function() vim.lsp.buf.format({ async = true }) end, opts('Format'))
  end,
})

-- ==========================================================================
-- Enable LSP servers (native 0.13)
-- ==========================================================================
vim.lsp.enable({
  'lua_ls',
  'ts_ls',
  'svelte',
  'rust_analyzer',
  'gopls',
  'pyright',
  'clangd',
  'elixirls',
  'tailwindcss',
  'html',
  'cssls',
  'jsonls',
})

-- ==========================================================================
-- Diagnostics
-- ==========================================================================
vim.diagnostic.config({
  virtual_text = { spacing = 4, prefix = '' },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = true },
})
