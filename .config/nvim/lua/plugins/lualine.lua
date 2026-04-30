-- ==========================================================================
-- Lualine
-- ==========================================================================
local lualine = SafeRequire('lualine')
if lualine then
  lualine.setup({
    options = {
      theme = 'tokyonight',
      component_separators = { left = '', right = '' },
      section_separators = { left = '', right = '' },
      globalstatus = true,
    },
    sections = {
      lualine_a = { 'mode' },
      lualine_b = { 'branch', 'diff', 'diagnostics' },
      lualine_c = { { 'filename', path = 1 } },
      lualine_x = { 'encoding', 'fileformat', 'filetype' },
      lualine_y = { 'progress' },
      lualine_z = { 'location' },
    },
  })
end

-- ==========================================================================
-- Devicons
-- ==========================================================================
local devicons = SafeRequire('nvim-web-devicons')
if devicons then devicons.setup() end
