-- ==========================================================================
-- Mini modules
-- ==========================================================================
if SafeRequire('mini.pairs') then require('mini.pairs').setup() end
if SafeRequire('mini.surround') then
  require('mini.surround').setup({
    mappings = {
      add = 'gza',
      delete = 'gzd',
      find = 'gzf',
      find_left = 'gzF',
      highlight = 'gzh',
      replace = 'gzr',
      update_n_lines = 'gzn',
    },
  })
end

local indentscope = SafeRequire('mini.indentscope')
if indentscope then
  indentscope.setup({
    symbol = '|',
    draw = { animation = indentscope.gen_animation.none() },
  })
end

if SafeRequire('mini.ai') then require('mini.ai').setup() end

local mininotify = SafeRequire('mini.notify')
if mininotify then
  mininotify.setup()
  vim.notify = mininotify.make_notify()
end
