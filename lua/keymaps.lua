local wk = require("which-key")

wk.add({
	-- General / editing
	{ "<Esc>", "<cmd>nohlsearch<CR>", desc = "Clear search highlights", mode = "n" },
	{
		"<leader>q",
		function()
			vim.diagnostic.setloclist()
		end,
		desc = "Open diagnostic Quickfix list",
		mode = "n",
	},
	{ "<Esc><Esc>", "<C-\\><C-n>", desc = "Exit terminal mode", mode = "t" },

	-- Scrolling (center cursor)
	{ "<C-d>", "<C-d>zz", desc = "Half page down (center)", mode = "n" },
	{ "<C-u>", "<C-u>zz", desc = "Half page up (center)", mode = "n" },

	-- Change directory to current file
	{
		"<leader>cd",
		function()
			vim.fn.chdir(vim.fn.expand("%:p:h"))
		end,
		desc = "Move to current file's directory",
		mode = "n",
	},

	-- Window navigation
	{ "<C-h>", "<C-w><C-h>", desc = "Focus left window", mode = "n" },
	{ "<C-j>", "<C-w><C-j>", desc = "Focus lower window", mode = "n" },
	{ "<C-k>", "<C-w><C-k>", desc = "Focus upper window", mode = "n" },
	{ "<C-l>", "<C-w><C-l>", desc = "Focus right window", mode = "n" },

	-- Buffer navigation (non-leader)
	{ "<S-l>", "<cmd>bnext<CR>", desc = "Next buffer", mode = "n" },
	{ "<S-h>", "<cmd>bprevious<CR>", desc = "Previous buffer", mode = "n" },

	-- Buffers group
	{ "<leader>b", group = "buffers" },
	{ "<leader>bd", "<cmd>bdelete<CR>", desc = "Delete buffer", mode = "n" },
	{ "<leader>bn", "<cmd>bnext<CR>", desc = "Next buffer", mode = "n" },
	{ "<leader>bp", "<cmd>bprevious<CR>", desc = "Previous buffer", mode = "n" },

	-- Diagnostics group
	{ "<leader>d", group = "diagnostics" },
	{
		"<leader>dn",
		function()
			vim.diagnostic.jump({ count = 1, float = true })
		end,
		desc = "Next diagnostic",
		mode = "n",
	},
	{
		"<leader>d,",
		function()
			vim.diagnostic.jump({ count = -1, float = true })
		end,
		desc = "Previous diagnostic",
		mode = "n",
	},

	-- Files group
	{ "<leader>f", group = "file" },
	{ "<leader>fn", "<cmd>enew<CR>", desc = "New file", mode = "n" },
})
