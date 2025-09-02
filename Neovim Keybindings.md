---
tags:
  - neovim
  - keybindings
  - reference
aliases:
  - nvim-keys
  - vim-shortcuts
created: 2025-08-19
---

# Neovim Keybindings

> [!info] Leader Key
> The leader key is set to `<Space>`

## Quick Reference

| Key | Mode | Category | Source | Description |
|-----|------|----------|--------|-------------|
| `<Esc>` | n | Core | keymaps.lua:9 | Clear search highlights |
| `<Esc><Esc>` | t | Core | keymaps.lua:13 | Exit terminal mode |
| `<leader>q` | n | Core | keymaps.lua:10 | Open diagnostic quickfix list |
| `<C-h>` | n | Window | keymaps.lua:16 | Move focus to left window |
| `<C-l>` | n | Window | keymaps.lua:17 | Move focus to right window |
| `<C-j>` | n | Window | keymaps.lua:18 | Move focus to lower window |
| `<C-k>` | n | Window | keymaps.lua:19 | Move focus to upper window |
| `<leader>wsd` | n | Window | keymaps.lua:35 | Split window below |
| `<leader>wsr` | n | Window | keymaps.lua:36 | Split window right |
| `<leader>wd` | n | Window | keymaps.lua:37 | Delete window |
| `<S-h>` | n | Buffer | keymaps.lua:23 | Previous buffer |
| `<S-l>` | n | Buffer | keymaps.lua:22 | Next buffer |
| `<leader>bd` | n | Buffer | keymaps.lua:40 | Delete buffer |
| `<leader>bn` | n | Buffer | keymaps.lua:41 | Next buffer |
| `<leader>bp` | n | Buffer | keymaps.lua:42 | Previous buffer |
| `<leader>dn` | n | Diagnostic | keymaps.lua:26 | Next diagnostic |
| `<leader>dp` | n | Diagnostic | keymaps.lua:30 | Previous diagnostic |
| `<leader>fn` | n | File | keymaps.lua:45 | New file |
| `<leader>ul` | n | UI | keymaps.lua:48 | Toggle line numbers |
| `<leader>ur` | n | UI | keymaps.lua:49 | Toggle relative numbers |
| `<leader>mk` | n | Move | keymaps.lua:54 | Move line up |
| `<leader>mj` | n | Move | keymaps.lua:58 | Move line down |
| `<leader><leader>` | n | Telescope | telescope.lua:79 | Find files |
| `<leader>ff` | n | Telescope | telescope.lua:80 | Find files |
| `<leader>fg` | n | Telescope | telescope.lua:81 | Files in Git |
| `<leader>sh` | n | Telescope | telescope.lua:84 | Search Help |
| `<leader>sk` | n | Telescope | telescope.lua:85 | Search Keymaps |
| `<leader>sf` | n | Telescope | telescope.lua:86 | Search Files |
| `<leader>ss` | n | Telescope | telescope.lua:87 | Search Select Telescope |
| `<leader>sw` | n | Telescope | telescope.lua:88 | Search current Word |
| `<leader>sg` | n | Telescope | telescope.lua:89 | Search by Grep |
| `<leader>sd` | n | Telescope | telescope.lua:90 | Search Diagnostics |
| `<leader>sr` | n | Telescope | telescope.lua:91 | Search Resume |
| `<leader>s.` | n | Telescope | telescope.lua:92 | Search Recent Files |
| `<leader>sb` | n | Telescope | telescope.lua:93 | Search existing Buffers |
| `<leader>/` | n | Telescope | telescope.lua:96 | Fuzzy search in current buffer |
| `<leader>s/` | n | Telescope | telescope.lua:103 | Search in Open Files |
| `<leader>sn` | n | Telescope | telescope.lua:110 | Search Neovim config files |
| `<leader>jj` | n | Telescope | telescope.lua:122 | Jump list |
| `<leader>jm` | n | Telescope | telescope.lua:123 | Marks |
| `gd` | n | LSP | telescope.lua:115 | Goto Definition |
| `gr` | n | LSP | telescope.lua:116 | Goto References |
| `gi` | n | LSP | telescope.lua:117 | Goto Implementation |
| `gt` | n | LSP | telescope.lua:118 | Goto Type Definition |
| `grD` | n | LSP | lspconfig.lua:295 | Goto Declaration |
| `<leader>ws` | n | LSP | telescope.lua:119 | Open Workspace Symbols |
| `grn` | n | LSP | lspconfig.lua:293 | Goto Rename |
| `gra` | n/v | LSP | lspconfig.lua:294 | Goto Action |
| `K` | n | LSP | lspconfig.lua:298 | Hover Documentation |
| `<C-k>` | i | LSP | lspconfig.lua:299 | Signature Documentation |
| `<leader>cf` | n | Format | conform.lua:88 | Code Format |
| `]h` | n | Git | gitsigns.lua:32 | Next hunk |
| `[h` | n | Git | gitsigns.lua:41 | Previous hunk |
| `]H` | n | Git | gitsigns.lua:50 | Last hunk |
| `[H` | n | Git | gitsigns.lua:54 | First hunk |
| `<leader>Gs` | n/v | Git | gitsigns.lua:59,63 | Git stage hunk |
| `<leader>Gr` | n/v | Git | gitsigns.lua:67,71 | Git reset hunk |
| `<leader>GS` | n | Git | gitsigns.lua:75 | Git stage buffer |
| `<leader>Gu` | n | Git | gitsigns.lua:79 | Git undo stage hunk |
| `<leader>GR` | n | Git | gitsigns.lua:83 | Git reset buffer |
| `<leader>Gp` | n | Git | gitsigns.lua:87 | Git preview hunk |
| `<leader>Gb` | n | Git | gitsigns.lua:91 | Git blame line |
| `<leader>Gd` | n | Git | gitsigns.lua:95 | Git diff this |
| `<leader>GD` | n | Git | gitsigns.lua:99 | Git diff this ~ |
| `<leader>xx` | n | Trouble | trouble.lua:25 | Diagnostics (Trouble) |
| `<leader>xX` | n | Trouble | trouble.lua:26 | Buffer Diagnostics (Trouble) |
| `<leader>cs` | n | Trouble | trouble.lua:27 | Symbols (Trouble) |
| `<leader>cl` | n | Trouble | trouble.lua:28 | LSP Definitions/references (Trouble) |
| `<leader>xL` | n | Trouble | trouble.lua:29 | Location List (Trouble) |
| `<leader>xQ` | n | Trouble | trouble.lua:30 | Quickfix List (Trouble) |

## Categories

> [!tip] Most Used
> - `<leader><leader>` - Find files (fastest way to open files)
> - `<leader>sg` - Search by grep (find text in project)
> - `gd` - Go to definition
> - `K` - Hover documentation

### Window Management
- **Focus**: `<C-h/j/k/l>` to move between windows
- **Split**: `<leader>wsd` (below), `<leader>wsr` (right)
- **Close**: `<leader>wd`

### Buffer Operations  
- **Navigation**: `<S-h>` (previous), `<S-l>` (next)
- **Management**: `<leader>bd` (delete)

### Git Workflow
- **Hunks**: `]h`/`[h` to navigate, `<leader>Gs` to stage
- **Buffer**: `<leader>GS` to stage all, `<leader>Gp` to preview
- **Info**: `<leader>Gb` for blame, `<leader>Gd` for diff

### Code Navigation
- **Go to**: `gd` (definition), `gr` (references), `gi` (implementation)
- **Actions**: `gra` (code actions), `grn` (rename)
- **Help**: `K` (hover), `<C-k>` (signature in insert mode)

---
*Auto-generated from Neovim configuration*