-- ==========================================================================
-- Plugins (vim.pack)
-- ==========================================================================

-- Custom packer commands
-- NOTE: pack add
vim.api.nvim_create_user_command("PackAdd", function(opts)
    vim.pack.add(opts.fargs)
end, { nargs = "+", desc = "Add plugins (PackAdd user/repo)", })

-- NOTE: pack update
vim.api.nvim_create_user_command("PackUpdate", function(opts)
    if opts.args ~= "" then
        -- update specific plugins
        local plugins = vim.split(opts.args, "%s+", { trimempty = true })
        vim.pack.update(plugins)
    else
        -- update all
        vim.pack.update()
    end
end, { desc = "Update all plugins or specific ones", nargs = "*", }
)

-- NOTE: pack del
vim.api.nvim_create_user_command("PackDel", function(opts)
    vim.pack.del(opts.fargs)
end, { nargs = "+", desc = "Delete plugins (space separated)" })

-- NOTE: pack nonactive - show all non active plugins on disk but removed from pack.lua
vim.api.nvim_create_user_command("PackCheck", function()
    local non_active = vim.iter(vim.pack.get())
        :filter(function(x) return not x.active end)
        :map(function(x) return x.spec.name end)
        :totable()

    if #non_active == 0 then
        vim.notify("🆗 No non-active plugins found!", vim.log.levels.INFO)
        return
    end

    vim.print("😴 Non-active plugins :")
    print(" ")
    -- vim.print(non_active)
    for _, name in ipairs(non_active) do
        print(name)
    end

    print(" ")

    local choice = vim.fn.confirm(
        "Delete ALL non-active plugins from disk?",
        "&Yes\n&No",
        2  -- default = No
    )

    if choice == 1 then
        vim.pack.del(non_active)
        vim.notify("🗑️  Deleted " .. #non_active .. " non-active plugin(s)", vim.log.levels.INFO)
        print("Non-active plugins deleted!")
        vim.api.nvim_exec_autocmds("User", { pattern = "PackChanged" })
    else
        vim.notify("Cancelled. No plugins were deleted!", vim.log.levels.INFO)
    end
end, { desc = "List non active plugins and select to delete"})

vim.pack.add({
  -- Colorscheme
  'https://github.com/folke/tokyonight.nvim',

  -- Treesitter
  'https://github.com/nvim-treesitter/nvim-treesitter',

  -- Completion & snippets
  'https://github.com/rafamadriz/friendly-snippets',
  'https://github.com/saghen/blink.cmp',

  'https://github.com/ThePrimeagen/harpoon',

  -- Navigation
  'https://github.com/folke/flash.nvim',
  'https://github.com/ibhagwan/fzf-lua',

  -- Mini modules
  'https://github.com/echasnovski/mini.nvim',

  -- Auto close/rename HTML tags
  'https://github.com/windwp/nvim-ts-autotag',

  -- Commenting
  'https://github.com/numToStr/Comment.nvim',

  -- File explorer
  'https://github.com/stevearc/oil.nvim',

  -- Quickfix
  'https://github.com/stevearc/quicker.nvim',

  -- Statusline
  'https://github.com/nvim-lualine/lualine.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',

  -- Which-key
  'https://github.com/folke/which-key.nvim',

  -- Dashboard
  'https://github.com/goolord/alpha-nvim',

  -- Sessions
  'https://github.com/folke/persistence.nvim',

  -- Git
  'https://github.com/NeogitOrg/neogit',
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/lewis6991/gitsigns.nvim',

  -- LSP
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/williamboman/mason.nvim',
  'https://github.com/williamboman/mason-lspconfig.nvim',
})
