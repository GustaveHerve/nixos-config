return {
    {
        -- Treesitter
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        init = function()
            vim.api.nvim_create_autocmd('FileType', { 
                callback = function() 
                -- Enable treesitter highlighting and disable regex syntax
                pcall(vim.treesitter.start) 
                -- Enable treesitter-based indentation
                vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" 
                end, 
            }) 
        end,

init = function()
  local ensureInstalled = {
    'lua', 'python', 'typescript',
    -- ... your parsers
  }
  local alreadyInstalled = require('nvim-treesitter.config').get_installed()
  local parsersToInstall = vim.iter(ensureInstalled)
    :filter(function(parser)
      return not vim.tbl_contains(alreadyInstalled, parser)
    end)
    :totable()
  require('nvim-treesitter').install(parsersToInstall)
end,
    },
    {
        "nvim-telescope/telescope.nvim",
        tag = "v0.2.1",
        dependencies = {
            "nvim-lua/plenary.nvim",
            -- optional but recommended
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        },
    },
    {
        -- Nvim-web-devicons
        "nvim-tree/nvim-web-devicons",
        opts = {},
    },
}
