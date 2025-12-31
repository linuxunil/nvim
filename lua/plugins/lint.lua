return {
	{
		"mfussenegger/nvim-lint",
		optional = true,
		opts = function(_, opts)
			opts.linters_by_ft = {
				-- See lua/plugins/lang.lua for language-specific configuration
				elixir = { "credo" }, -- Elixir linting with credo
			}

			opts.linters = {
				credo = {
					condition = function(ctx)
						return vim.fs.find({ ".credo.exs" }, { path = ctx.filename, upward = true })[1]
					end,
				},
			}
		end,
	},
	{
		"nvimtools/none-ls.nvim",
		optional = true,
		opts = function(_, opts)
			local nls = require("null-ls")
			opts.sources = vim.list_extend(opts.sources or {}, {
				nls.builtins.diagnostics.credo.with({
					condition = function(utils)
						return utils.root_has_file(".credo.exs")
					end,
				}),
			})
		end,
	},
}
