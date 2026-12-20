--[[
vim.lua
This file is loaded first in init.lua
This is where all vim.o, vim.opt etc... options should be put
--]]

-- Map leader to <space>
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Tabs
vim.opt.tabstop = 4        -- Tabs are 4 spaces
vim.opt.shiftwidth = 4     -- Autoindent step are 4 spaces
vim.opt.expandtab = true   -- Always use spaces for tabs
vim.opt.smartindent = true -- Smart autoindenting for C

-- Color line/col
vim.opt.colorcolumn = "120" -- Color line at col=120
vim.opt.cursorline = true   -- Color line where cursor is

-- Set highlight on search
vim.opt.hlsearch = true

-- Make line numbers default
vim.opt.number = true
vim.opt.relativenumber = true

-- Enable mouse mode
vim.opt.mouse = "a"

-- Sync clipboard between OS and Neovim.
vim.opt.clipboard = "unnamedplus"

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or capital in search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.wo.signcolumn = "yes"

-- Decrease update time
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300

-- Set completeopt to have a better completion experience
vim.opt.completeopt = "menuone,noselect"

-- NOTE: You should make sure your terminal supports this
vim.opt.termguicolors = true

-- Make conform the default formatexpr
vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

vim.o.winborder = "rounded"

-- Folds
vim.opt.foldmethod = "expr"
-- Default to treesitter folding
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
-- Prefer LSP folding if client supports it
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client:supports_method("textDocument/foldingRange") then
            local win = vim.api.nvim_get_current_win()
            vim.wo[win][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
        end
    end,
})

vim.opt.foldlevel = 99

-- Show file name in terminal title bar
vim.opt.title = true

-- Split window puts a window to the right instead of left
vim.opt.splitright = true
