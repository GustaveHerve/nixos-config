------------------
-- Vim settings --
------------------

-- Tab settings
vim.opt.tabstop = 4         -- TAB chars are displayed as 4 spaces
vim.opt.expandtab = true    -- TAB insert spaces instead of TAB chars
vim.opt.shiftwidth = 4      -- 4 spaces means one indent level for shift operations (e.g. <<, >>)
vim.opt.softtabstop = 4     -- TAB key press inserts 4 spaces, BS then removes 4 spaces
vim.opt.autoindent = true
vim.opt.smartindent = true

-- Clipboard
vim.opt.clipboard = "unnamedplus"  -- Use WM system clipboard for yank, delete, etc.

-- Search
vim.opt.ignorecase = true       -- Ignore case by default when searching
vim.opt.smartcase = true        -- Search becomes automatically case sensitive upon adding uppercase chars
vim.opt.incsearch = true        -- Show partial matches while typing
vim.opt.hlsearch = true         -- Highlight last search results

-- Wrap
vim.opt.wrap = true             -- Enable line-wrapping
vim.opt.linebreak = true        -- Prevent breaking lines inside words
vim.opt.breakindent = true      -- Preserve indentation after a line break

-- Cursor
vim.opt.cursorline = true       -- Highlight cursor line

-- Split
vim.opt.splitbelow = true       -- New horizontal splits open below instead of on top
vim.opt.splitright = true       -- New vetical splits open on the right instead of on the left

-- Signs and visual helpers
vim.opt.colorcolumn = "120"     -- Column line at 120 chars
vim.opt.relativenumber = true   -- Enable relative line number
vim.opt.signcolumn = "yes"      -- Always show the sign column on the left
vim.opt.list = true             -- Show trailing whitespaces, tabs, etc.
vim.opt.showcmd = true          -- Show a partial commands help

-- History, undo
vim.opt.undofile = true         -- Enable undo file

-- Misc
vim.opt.termguicolors = true

------------------
---- Plugins -----
------------------

vim.pack.add { 
    { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
    'https://github.com/nvim-mini/mini.nvim',
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/neovim/nvim-lspconfig',
};

-- Mini.nvim modules setup
require('mini.surround').setup()
require('mini.pairs').setup()
require('mini.indentscope').setup()

-- Theme setup
vim.cmd.colorscheme("catppuccin-mocha")

------------------
------ LSP -------
------------------

-- Ensure some treesitter parsers are installed by default
require('nvim-treesitter').install({ 'rust', 'c', 'lua' })

-- Enable LSPs
vim.lsp.enable({ 'clangd', 'rust_analyzer' })

-- Fold settings
vim.opt.foldmethod = 'expr'                     -- Enable expression folding instead of manual
vim.opt.foldexpr = vim.treesitter.foldexpr      -- Set default foldexpr to treesitter
vim.opt.foldlevel = 99                          -- Unfold everything on startup
