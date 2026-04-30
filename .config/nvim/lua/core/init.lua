-- ==========================================================================
-- Core
-- ==========================================================================
require('core.options')
require('core.keymaps')

vim.loader.enable()

-- Helper: safe require (used by plugin configs)
function SafeRequire(mod)
  local ok, m = pcall(require, mod)
  if not ok then return nil end
  return m
end
