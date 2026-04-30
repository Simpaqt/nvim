-- ==========================================================================
-- Options
-- ==========================================================================
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
require('vim._core.ui2').enable({
    enable = true,
    msg = {
        target = "cmd", -- options: cmd(classic), msg(similar to noice)
        pager = { height = 0.5 },
        dialog = { height = 0.5 },
        cmd    = { height = 0.5 },
        msg   = { height = 0.5, timeout = 4500 },
    },
})

local o = vim.o
o.number = true
o.relativenumber = true
o.signcolumn = 'yes'
o.cursorline = true

o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.smartindent = true

o.wrap = false
o.linebreak = true
o.breakindent = true

o.ignorecase = true
o.smartcase = true

o.splitbelow = true
o.splitright = true

o.termguicolors = true
o.scrolloff = 8
o.sidescrolloff = 8
o.updatetime = 250
o.timeoutlen = 300

o.undofile = true
o.swapfile = false

o.clipboard = 'unnamedplus'
o.completeopt = 'menu,menuone,noselect'
o.pumheight = 10

o.showmode = false
o.hidden = true -- allow switching buffers without saving
o.laststatus = 3 -- global statusline

vim.api.nvim_create_autocmd('TextYankPost', {
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank({ timeout = 200 })
  end,
})
