-- ==========================================================================
-- Persistence (sessions)
-- ==========================================================================
local persistence = SafeRequire('persistence')
if persistence then
  persistence.setup()
end

local map = vim.keymap.set
map('n', '<leader>ps', function() require('persistence').load() end, { desc = 'Restore session (cwd)' })
map('n', '<leader>pl', function() require('persistence').load({ last = true }) end, { desc = 'Restore last session' })
map('n', '<leader>pd', function() require('persistence').stop() end, { desc = 'Stop session recording' })
