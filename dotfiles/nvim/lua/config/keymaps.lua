--[[
maps.lua

Mappings should go here
--]]

-- Telescope
local telescope = require("telescope.builtin")
vim.keymap.set("n", "<leader>sf", telescope.find_files, { desc = "[S]earch [F]iles" })
vim.keymap.set("n", "<leader>sg", telescope.live_grep, { desc = "[S]earch by [G]rep" })
vim.keymap.set("n", "<leader>sh", telescope.help_tags, { desc = "[S]earch [H]elp" })
vim.keymap.set("n", "<leader>sk", telescope.keymaps, { desc = "[S]earch [K]eymaps" })
vim.keymap.set("n", "<leader>ss", telescope.builtin, { desc = "[S]earch [S]elect Telescope" })
vim.keymap.set("n", "<leader>sw", telescope.grep_string, { desc = "[S]earch current [W]ord" })
vim.keymap.set("n", "<leader>sd", telescope.diagnostics, { desc = "[S]earch [D]iagnostics" })
vim.keymap.set("n", "<leader>sr", telescope.resume, { desc = "[S]earch [R]esume" })
vim.keymap.set("n", "<leader>s.", telescope.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
vim.keymap.set("n", "<leader><leader>", telescope.buffers, { desc = "[ ] Find existing buffers" })

vim.keymap.set("n", "<leader>fu", telescope.lsp_references, { desc = "[F]ind [U]sages" })
vim.keymap.set("n", "<leader>fd", telescope.lsp_definitions, { desc = "[F]ind [D]efinitions" })
vim.keymap.set("n", "<leader>fi", telescope.lsp_implementations, { desc = "[F]ind [I]mplementations" })

-- Diagnostics
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

-- Neogen
vim.api.nvim_set_keymap("n", "<Leader>nf", ":lua require('neogen').generate()<CR>", { noremap = true, silent = true })

-- Shortcuts

-- Persistent bottom terminal

local bottom_term_win = nil

local function toggle_bottom_terminal(keep_focus)
	-- If terminal window exists and is still valid, close it
	if bottom_term_win and vim.api.nvim_win_is_valid(bottom_term_win) then
		vim.api.nvim_win_close(bottom_term_win, true)
		bottom_term_win = nil
		return
	end

	-- Save current window (for keep_focus)
	local cur_win = vim.api.nvim_get_current_win()

	-- Open terminal at bottom
	vim.cmd("botright new")
	vim.cmd("resize 8")
	vim.cmd("terminal")

	-- Store terminal window ID
	bottom_term_win = vim.api.nvim_get_current_win()

	-- If keeping focus, return to previous window
	if keep_focus then
		vim.api.nvim_set_current_win(cur_win)
	end
end

-- Lowercase t → move focus to terminal
vim.keymap.set("n", "<leader>t", function()
	toggle_bottom_terminal(false)
end, { desc = "[t] Toggle bottom terminal (focus)" })

-- Uppercase T → keep focus in current buffer
vim.keymap.set("n", "<leader>T", function()
	toggle_bottom_terminal(true)
end, { desc = "[T] Toggle bottom terminal (no focus)" })
