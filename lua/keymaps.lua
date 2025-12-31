local wk = require("which-key")

wk.add({
	-- General / editing
	{ "<leader>", group = "General" },
	{
		"<leader>q",
		function()
			vim.diagnostic.setloclist()
		end,
		desc = "Open diagnostic Quickfix list",
		mode = "n",
	},
	{
		"<leader>cd",
		function()
			vim.fn.chdir(vim.fn.expand("%:p:h"))
		end,
		desc = "Move to current file's directory",
		mode = "n",
	},
	{ "<Esc>", "<cmd>nohlsearch<CR>", desc = "Clear search highlights", mode = "n" },
	{ "<Esc><Esc>", "<C-\\_><C-n>", desc = "Exit terminal mode", mode = "t" },

	-- Scrolling (center cursor)
	{ "<C-d>", "<C-d>zz", desc = "Half page down (center)", mode = "n" },
	{ "<C-u>", "<C-u>zz", desc = "Half page up (center)", mode = "n" },

	-- Window navigation
	{ "<C-h>", "<C-w><C-h>", desc = "Focus left window", mode = "n" },
	{ "<C-j>", "<C-w><C-j>", desc = "Focus lower window", mode = "n" },
	{ "<C-k>", "<C-w><C-k>", desc = "Focus upper window", mode = "n" },
	{ "<C-l>", "<C-w><C-l>", desc = "Focus right window", mode = "n" },

	-- Buffer navigation
	{ "<leader>b", group = "Buffers" },
	{ "<leader>bd", "<cmd>bdelete<CR>", desc = "Delete buffer", mode = "n" },
	{ "<leader>bn", "<cmd>bnext<CR>", desc = "Next buffer", mode = "n" },
	{ "<leader>bp", "<cmd>bprevious<CR>", desc = "Previous buffer", mode = "n" },
	{ "<S-l>", "<cmd>bnext<CR>", desc = "Next buffer", mode = "n" },
	{ "<S-h>", "<cmd>bprevious<CR>", desc = "Previous buffer", mode = "n" },

	-- Files
	{ "<leader>f", group = "Files" },
	{ "<leader><leader>", "<cmd>Telescope find_files<CR>", desc = "Find files" },
	{ "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
	{ "<leader>fg", "<cmd>Telescope git_files<CR>", desc = "Find files in git" },
	{ "<leader>fn", "<cmd>enew<CR>", desc = "New file", mode = "n" },
	-- { "<leader>e", "<cmd>F<CR>", desc = "Open Oil file explorer", mode = "n" },

	-- Search
	{ "<leader>s", group = "Search" },
	{ "<leader>sh", "<cmd>Telescope help_tags<CR>", desc = "Search help tags" },
	{ "<leader>sk", "<cmd>Telescope keymaps<CR>", desc = "Search keymaps" },
	{ "<leader>sf", "<cmd>Telescope find_files<CR>", desc = "Search files" },
	{ "<leader>ss", "<cmd>Telescope builtin<CR>", desc = "Search select Telescope" },
	{ "<leader>sw", "<cmd>Telescope grep_string<CR>", desc = "Search current word" },
	{ "<leader>sg", "<cmd>Telescope live_grep<CR>", desc = "Search by grep" },
	{ "<leader>sd", "<cmd>Telescope diagnostics<CR>", desc = "Search diagnostics" },
	{ "<leader>sr", "<cmd>Telescope resume<CR>", desc = "Search resume" },
	{ "<leader>s.", "<cmd>Telescope oldfiles<CR>", desc = "Search recent files" },
	{ "<leader>sb", "<cmd>Telescope buffers<CR>", desc = "Search buffers" },
	{
		"<leader>/",
		function()
			require("telescope.builtin").current_buffer_fuzzy_find()
		end,
		desc = "Fuzzy search in current buffer",
	},
	{
		"<leader>s/",
		function()
			require("telescope.builtin").live_grep({ grep_open_files = true })
		end,
		desc = "Search in open files",
	},
	{
		"<leader>sn",
		function()
			require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })
		end,
		desc = "Search Neovim config files",
	},

	-- LSP
	{ "g", group = "LSP" },
	{ "gd", "<cmd>Telescope lsp_definitions<CR>", desc = "Goto definition" },
	{ "gr", "<cmd>Telescope lsp_references<CR>", desc = "Goto references" },
	{ "gi", "<cmd>Telescope lsp_implementations<CR>", desc = "Goto implementation" },
	{ "gt", "<cmd>Telescope lsp_type_definitions<CR>", desc = "Goto type definition" },
	{ "grn", vim.lsp.buf.rename, desc = "Goto rename" },
	{ "gra", vim.lsp.buf.code_action, desc = "Goto action" },
	{ "grD", vim.lsp.buf.declaration, desc = "Goto declaration" },
	{ "<leader>K", vim.lsp.buf.hover, desc = "Hover documentation" },
	{ "<C-k>", vim.lsp.buf.signature_help, desc = "Signature help", mode = "i" },
	{ "<leader>ws", "<cmd>Telescope lsp_dynamic_workspace_symbols<CR>", desc = "Workspace symbols" },

	-- Code Actions
	{ "<leader>c", group = "Code" },
	{
		"<leader>cf",
		function()
			vim.lsp.buf.format({ async = true })
		end,
		desc = "Code format",
	},
	{ "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols (Trouble)" },
	{
		"<leader>cl",
		"<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
		desc = "LSP Definitions / references / ... (Trouble)",
	},

	-- Diagnostics
	{ "<leader>d", group = "Diagnostics" },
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

	-- Trouble
	{ "<leader>x", group = "Trouble" },
	{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
	{ "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)" },
	{ "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "Location List (Trouble)" },
	{ "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List (Trouble)" },

	-- Jumps
	{ "<leader>j", group = "Jumps" },
	{ "<leader>jj", "<cmd>Telescope jumplist<CR>", desc = "Jump list" },
	{ "<leader>jm", "<cmd>Telescope marks<CR>", desc = "Marks" },
})
