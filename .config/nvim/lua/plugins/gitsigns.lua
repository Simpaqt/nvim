-- ==========================================================================
-- Gitsigns
-- ==========================================================================
local gitsigns = SafeRequire('gitsigns')
if gitsigns then
  gitsigns.setup({
    signs = {
      add          = { text = '|' },
      change       = { text = '|' },
      delete       = { text = '_' },
      topdelete    = { text = '-' },
      changedelete = { text = '~' },
      untracked    = { text = '|' },
    },
    on_attach = function(bufnr)
      local gs = require('gitsigns')
      local map = vim.keymap.set
      local function bmap(mode, lhs, rhs, desc)
        map(mode, lhs, rhs, { buffer = bufnr, desc = desc })
      end

      -- Navigation
      bmap('n', ']h', function() gs.nav_hunk('next') end, 'Next hunk')
      bmap('n', '[h', function() gs.nav_hunk('prev') end, 'Previous hunk')

      -- Actions
      bmap('n', '<leader>hs', gs.stage_hunk, 'Stage hunk')
      bmap('n', '<leader>hr', gs.reset_hunk, 'Reset hunk')
      bmap('v', '<leader>hs', function() gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, 'Stage hunk')
      bmap('v', '<leader>hr', function() gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, 'Reset hunk')
      bmap('n', '<leader>hS', gs.stage_buffer, 'Stage buffer')
      bmap('n', '<leader>hu', gs.undo_stage_hunk, 'Undo stage hunk')
      bmap('n', '<leader>hR', gs.reset_buffer, 'Reset buffer')
      bmap('n', '<leader>hp', gs.preview_hunk, 'Preview hunk')
      bmap('n', '<leader>hb', function() gs.blame_line({ full = true }) end, 'Blame line')
      bmap('n', '<leader>hd', gs.diffthis, 'Diff this')
      bmap('n', '<leader>hD', function() gs.diffthis('~') end, 'Diff this ~')
      bmap('n', '<leader>tb', gs.toggle_current_line_blame, 'Toggle line blame')
      bmap('n', '<leader>td', gs.toggle_deleted, 'Toggle deleted')
    end,
  })
end
