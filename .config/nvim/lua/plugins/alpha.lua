-- ==========================================================================
-- Alpha (Dashboard)
-- ==========================================================================
local alpha = SafeRequire('alpha')
if alpha then
  local dashboard = require('alpha.themes.dashboard')

  dashboard.section.header.val = {
    [[                                                    ]],
    [[  ███████╗██╗███╗   ███╗██████╗  █████╗            ]],
    [[  ██╔════╝██║████╗ ████║██╔══██╗██╔══██╗           ]],
    [[  ███████╗██║██╔████╔██║██████╔╝███████║           ]],
    [[  ╚════██║██║██║╚██╔╝██║██╔═══╝ ██╔══██║           ]],
    [[  ███████║██║██║ ╚═╝ ██║██║     ██║  ██║           ]],
    [[  ╚══════╝╚═╝╚═╝     ╚═╝╚═╝     ╚═╝  ╚═╝           ]],
    [[                                                    ]],
  }

  dashboard.section.buttons.val = {
    dashboard.button('f', '  Find Files', '<cmd>FzfLua files<cr>'),
    dashboard.button('r', '  Recent Files', '<cmd>FzfLua oldfiles<cr>'),
    dashboard.button('s', '  Remote Files (SSH)', function()
      vim.ui.input({ prompt = 'SSH path (user@host:/path): ' }, function(input)
        if input and input ~= '' then
          vim.cmd('Oil oil-ssh://' .. input)
        end
      end)
    end),
    dashboard.button('p', '  Restore Session', function() require('persistence').load() end),
    dashboard.button('c', '  Config Files', '<cmd>FzfLua files cwd=~/.config/nvim<cr>'),
    dashboard.button('n', '  New File', '<cmd>ene<cr>'),
    dashboard.button('q', '  Quit', '<cmd>qa<cr>'),
  }

  dashboard.section.footer.val = function()
    local stats = vim.tbl_count(vim.api.nvim_list_runtime_paths())
    return '  ' .. stats .. ' plugins loaded'
  end

  dashboard.section.header.opts.hl = 'AlphaHeader'
  dashboard.section.buttons.opts.hl = 'AlphaButtons'
  dashboard.section.footer.opts.hl = 'AlphaFooter'

  alpha.setup(dashboard.opts)

  vim.api.nvim_create_autocmd('User', {
    pattern = 'AlphaReady',
    callback = function()
      vim.o.laststatus = 0
      vim.o.showtabline = 0
    end,
  })
  vim.api.nvim_create_autocmd('User', {
    pattern = 'AlphaClosed',
    callback = function()
      vim.o.laststatus = 3
      vim.o.showtabline = 0
    end,
  })
end
