-- ==========================================================================
-- Blink.cmp
-- ==========================================================================
vim.cmd.packadd('friendly-snippets')
vim.cmd.packadd('blink.cmp')
local blink = SafeRequire('blink.cmp')
if blink then
  blink.setup({
    keymap = {
      preset = 'default',
      ['<CR>'] = { 'accept', 'fallback' },
      ['<C-j>'] = nil,
      ['<C-k>'] = nil,
    },
    appearance = {
      use_nvim_cmp_as_default = false,
      nerd_font_variant = 'mono',
    },
    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
      providers = {
        snippets = {
          opts = {
            extended_filetypes = {
              typescriptreact = { 'typescript', 'javascript', 'html' },
              javascriptreact = { 'javascript', 'html' },
              typescript = { 'javascript' },
              svelte = { 'typescript', 'javascript', 'html' },
            },
          },
        },
      },
    },
    completion = {
      documentation = {
        auto_show = false,
      },
      ghost_text = { enabled = true },
    },
    signature = { enabled = true },
  })
end
