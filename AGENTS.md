# Repository Guidelines

## Project Structure & Module Organization
- `init.lua`: Entry point; loads options, keymaps, autocmds, and plugins.
- `lua/`: All Lua modules.
  - `lua/options.lua`, `lua/keymaps.lua`, `lua/autocmds.lua`, `lua/neovide.lua`: Core config.
  - `lua/plugins/`: One file per plugin (e.g., `lspconfig.lua`, `telescope.lua`).
  - `lua/snippets/`: Language snippets (e.g., `go.lua`).
- `lazy-lock.json`: Plugin versions lockfile for lazy.nvim.
- `Neovim Keybindings.md`: Human-friendly reference for shortcuts.

## Build, Test, and Development Commands
- Install/sync plugins: `nvim '+Lazy sync'` — installs and updates per `lazy-lock.json`.
- Health check: `nvim '+checkhealth'` — verifies runtime dependencies.
- Smoke test (no UI): `nvim --headless '+luafile init.lua' '+qa'` — ensures config loads.
- Format (if installed): `stylua init.lua lua/` — formats Lua.
- Lint (if installed): `luacheck lua/` — static analysis for Lua.

## Coding Style & Naming Conventions
- Indent: 2 spaces; keep lines concise; end files with newline.
- Lua style: prefer `vim.o`/`vim.opt` consistently; avoid global state.
- Filenames: snake_case; plugin modules under `lua/plugins/<name>.lua`.
- Modules: return a setup function or table; avoid side effects on require.

## Testing Guidelines
- Startup: open Neovim and confirm no errors on launch.
- Health: run `:checkhealth` and resolve warnings.
- Module load: `:lua require('plugins.<name>')` to verify individual configs.
- Keep changes minimal and reversible; update `lazy-lock.json` only when necessary.

## Commit & Pull Request Guidelines
- Commits: use Conventional Commits, e.g., `feat:`, `fix:`, `refactor:`, `docs:`.
- PRs: include a brief description, rationale, before/after notes, and any keybinding or UI screenshots when relevant; reference issues if applicable.

## Security & Configuration Tips
- Do not commit secrets or machine-specific paths.
- To test in isolation, copy this folder to `~/.config/nvim-dev` and run: `NVIM_APPNAME=nvim-dev nvim`.
