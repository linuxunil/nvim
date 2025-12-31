-- Language-Specific Configuration
-- Consolidated language configs for Rust and Elixir development
--
-- This file contains all language-specific LSP, formatter, and linter configurations
-- See: lua/plugins/lspconfig.lua for LSP server setup
-- See: lua/plugins/conform.lua for formatter configuration
-- See: lua/plugins/lint.lua for linter configuration

return {
	-- ============================================================================
	-- RUST
	-- ============================================================================
	-- LSP Server: rust_analyzer
	-- Formatter: rustfmt
	-- Additional tools: cargo, clippy
	--
	-- Rust analyzer provides excellent IDE features out of the box
	-- For advanced features, consider adding rustaceanvim:
	-- {
	--   'mrcjkb/rustaceanvim',
	--   version = '^5',
	--   lazy = false,
	-- },

	-- ============================================================================
	-- ELIXIR
	-- ============================================================================
	-- LSP Server: elixir-ls (via expert)
	-- Formatter: mix format
	-- Linter: credo
	--
	-- Elixir-specific keybindings (defined in lspconfig.lua):
	--   <leader>cp - Convert to pipe operator
	--   <leader>cP - Convert from pipe operator

	-- ============================================================================
	-- LUA (for Neovim configuration only)
	-- ============================================================================
	-- LSP Server: lua_ls
	-- Formatter: stylua
	--
	-- Lua LSP is configured specifically for Neovim development
	-- See: lua/plugins/lspconfig.lua for lazydev.nvim integration
}
