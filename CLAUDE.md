# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a Neovim configuration based on kickstart.nvim (post-2026 rewrite), a minimal starting point for Neovim configuration. The codebase is primarily single-file (init.lua) with modular plugin extensions. Requires Neovim 0.12+.

## Commands

### Formatting and Linting
- **Format Lua code**: stylua via Mason tool installer (automatically configured)
- **Lint files**: nvim-lint with markdownlint for markdown files (markdownlint auto-installed via Mason)
- **Check formatting**: GitHub Actions workflow runs stylua formatting checks

### Development Workflow
- **Start Neovim**: `nvim` (plugins are cloned automatically on first start)
- **Plugin management**: built-in `vim.pack` (NOT lazy.nvim) — update with `:lua vim.pack.update()`
- **Health check**: `:checkhealth` (verify external dependencies)
- **Mason management**: `:Mason` (manage LSP servers, formatters, linters)

### Key External Dependencies
- `git`, `make`, `unzip`, C Compiler (`gcc`)
- `ripgrep` (for Telescope search functionality)
- Clipboard tool (xclip/xsel/wl-clipboard/win32yank)
- `node` + a clone of xdebug/vscode-php-debug at `~/code/vscode-php-debug` (for PHP debugging)
- Optional: Nerd Font (set `vim.g.have_nerd_font = true` in init.lua)

## Architecture

### File Structure
```
init.lua              # Main configuration file (single-file approach, numbered SECTIONs)
lua/
├── kickstart/        # Kickstart.nvim optional plugins (plain Lua modules)
│   ├── health.lua    # Health check functionality
│   └── plugins/
│       ├── autopairs.lua   (disabled)
│       ├── debug.lua       (enabled; Go + PHP/Xdebug adapters)
│       ├── gitsigns.lua    (disabled; gitsigns itself is set up in init.lua)
│       ├── indent_line.lua (enabled)
│       ├── lint.lua        (enabled; markdownlint)
│       └── neo-tree.lua    (disabled)
└── custom/           # User custom plugins and configurations
    └── plugins/
        ├── init.lua                  # Auto-loader: requires every sibling *.lua file
        ├── options.lua               # relativenumber, 4-space tabs
        ├── minuet.lua                # Claude AI inline completion (minuet-ai; Tab via blink in init.lua)
        ├── hardtime.lua              # Vim habit training
        ├── tmux-navigation.lua       # <C-h/j/k/l> across nvim/tmux panes
        └── format-changed-lines.lua  # Format only changed lines on save
```

### Plugin Management
- **Plugin manager**: Neovim's built-in `vim.pack` — plugins declared with `vim.pack.add { 'https://github.com/...' }` and configured immediately after with plain `require(...).setup()` calls. There is no lockfile and no lazy-loading framework.
- **LSP management**: Mason + mason-lspconfig + mason-tool-installer; servers enabled via `vim.lsp.config()`/`vim.lsp.enable()`
- **Treesitter**: nvim-treesitter `main` branch; parsers auto-install on FileType via an autocmd in init.lua

### Custom Extensions
- Monokai Pro colorscheme with the `machine` filter
- Relative line numbers, 4-space indentation defaults
- Claude AI inline completion via minuet-ai (needs ANTHROPIC_API_KEY)
- Format-on-save is intentionally handled by `custom/plugins/format-changed-lines.lua` (gitsigns-hunk-scoped) instead of conform's `format_on_save`
- PHP debugging via nvim-dap + vscode-php-debug (Xdebug on port 9000, `/app` path mapping)

## Development Notes

- The configuration follows kickstart.nvim principles: readable, documented, and minimal
- Custom plugins are plain Lua files in `lua/custom/plugins/` — the loader requires every `*.lua` there, so no registration step is needed
- LSP servers and tools are automatically installed via Mason
- This repo is consumed as a git submodule of the dotfiles repo (stowed to `~/.config/nvim`); after pushing changes here, bump the submodule pointer in dotfiles
