-- ==========================================================================
-- Colorscheme (tokyonight)
-- ==========================================================================
local tokyonight = SafeRequire('tokyonight')
if tokyonight then
  tokyonight.setup({
    style = 'night',
    transparent = true,
    terminal_colors = true,
    styles = {
      comments = { italic = true },
      keywords = { italic = true },
      sidebars = 'transparent',
      floats = 'transparent',
    },
  })
  vim.cmd.colorscheme('tokyonight')
end
