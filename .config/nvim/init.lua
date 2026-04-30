-- ==========================================================================
-- Neovim 0.13 Config - vim.pack + native LSP
-- ==========================================================================

-- Core settings (options, keymaps, vim.loader, SafeRequire)
require('core')

-- Plugin manager (vim.pack commands + plugin list)
require('pack')

-- Plugin configs (order matters: colorscheme first, LSP last)
local plugins = {
  'plugins.tokyonight',
  'plugins.undotree',
  'plugins.treesitter',
  'plugins.blink',
  'plugins.flash',
  'plugins.fzf',
  'plugins.mini',
  'plugins.autotag',
  'plugins.comment',
  'plugins.oil',
  'plugins.quicker',
  'plugins.lualine',
  'plugins.alpha',
  'plugins.whichkey',
  'plugins.persistence',
  'plugins.neogit',
  'plugins.gitsigns',
  'plugins.lsp',
}

for _, plugin in ipairs(plugins) do
  require(plugin)
end
