return {
	{ -- Autoformat
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		opts = {
			notify_on_error = false,
			format_on_save = function(bufnr)
				-- Disable "format_on_save lsp_fallback" for languages that don't
				-- have a well standardized coding style. You can add additional
				-- languages here or re-enable it for the disabled ones.
				local disable_filetypes = { c = true, cpp = true }
				if disable_filetypes[vim.bo[bufnr].filetype] then
					return nil
				else
					return {
						timeout_ms = 500,
						lsp_format = "fallback",
					}
				end
			end,
			formatters_by_ft = {
				-- See lua/plugins/lang.lua for language-specific configuration
				lua = { "stylua" }, -- For Neovim config files
				rust = { "rustfmt" }, -- Rust formatting
				elixir = { "mix" }, -- Elixir mix format
			},
		},
		config = function(_, opts)
			require("conform").setup(opts)

			-- Code formatting keybind
			vim.keymap.set("n", "<leader>cf", function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end, { desc = "Code [f]ormat" })
		end,
	},
}
-- vim: ts=2 sts=2 sw=2 et
