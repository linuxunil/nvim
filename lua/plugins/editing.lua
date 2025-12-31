-- Editing Enhancement Plugins
-- Consolidates: escape.lua, oil.lua, todo-comments.lua
return {
	-- mini.files - Buffer-based file explorer (like Oil but more stable)
	{
		"nvim-mini/mini.files",
		version = false,
		config = function()
			require("mini.files").setup({
				-- Customization of shown content
				content = {
					filter = nil, -- Predicate for which file system entries to show
					prefix = nil, -- What prefix to show to the left of file system entry
					sort = nil, -- In which order to show file system entries
				},
				-- Module mappings created only inside explorer
				mappings = {
					close = "q",
					go_in = "l", -- Enter directory or open file (same as Oil)
					go_in_plus = "<CR>",
					go_out = "h", -- Go to parent directory (same as Oil)
					go_out_plus = "H",
					reset = "<BS>",
					reveal_cwd = "@",
					show_help = "g?",
					synchronize = "=", -- Save changes (like :w in Oil)
					trim_left = "<",
					trim_right = ">",
				},
				-- General options
				options = {
					permanent_delete = true, -- Whether to delete permanently or move to trash
					use_as_default_explorer = true, -- Use mini.files as default file explorer
				},
				-- Customization of explorer windows
				windows = {
					max_number = math.huge, -- Maximum number of windows to show side by side
					preview = false, -- Whether to show preview of file/directory under cursor
					width_focus = 50, -- Width of focused window
					width_nofocus = 15, -- Width of non-focused windows
					width_preview = 25, -- Width of preview window
				},
			})

			-- Keybinding to open mini.files
			vim.keymap.set("n", "<leader>e", function()
				require("mini.files").open(vim.api.nvim_buf_get_name(0))
			end, { desc = "Open mini.files (current file)" })

			vim.keymap.set("n", "-", function()
				require("mini.files").open(vim.api.nvim_buf_get_name(0))
			end, { desc = "Open mini.files" })
		end,
	},

	-- Highlight todo, notes, etc in comments
	{
		"folke/todo-comments.nvim",
		event = "VimEnter",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = { signs = false },
		keys = {
			{
				"]t",
				function()
					require("todo-comments").jump_next()
				end,
				desc = "Next todo comment",
			},
			{
				"[t",
				function()
					require("todo-comments").jump_prev()
				end,
				desc = "Previous todo comment",
			},
		},
	},
}
