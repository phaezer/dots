# nvim

Personal Neovim configuration built on [AstroNvim v6](https://astronvim.com/), managed with [lazy.nvim](https://github.com/folke/lazy.nvim).

## Layout

```
init.lua              # bootstraps lazy.nvim and loads the modules below
lua/
  lazy_setup.lua      # lazy.nvim entry — imports AstroNvim, community, plugins
  community.lua       # AstroCommunity pack selection (languages, tools, themes)
  autocommands.lua    # custom autocommands
  neovide.lua         # Neovide GUI settings
  polish.lua          # final tweaks (colorscheme, terminal maps, codelens off)
  plugins/            # individual plugin specs and AstroNvim overrides
  colors/             # custom highlight overrides
  lib/                # helpers (hsluv)
  schemas/            # JSON schema helpers
after/                # ftplugin / ftdetect / lsp / queries overrides
snippets/             # custom snippets (LuaSnip)
```

`lua/plugins/_astrocore.lua`, `_astrolsp.lua`, `_astroui.lua` hold the AstroNvim core/LSP/UI overrides (keymaps, options, icons). Everything else under `lua/plugins/` is a topical plugin group: `ai.lua`, `git.lua`, `lsp.lua`, `treesitter.lua`, `themes.lua`, `lensline.lua`, etc.

## Notable Choices

- **Leader**: `<Space>`, localleader `,`
- **Default colorscheme**: `catppuccin-macchiato` (override with `NVIM_THEME` env var)
- **AI**: `sidekick.nvim` (NES + CLI bridge under `<Leader>A`) and `codecompanion.nvim` (chat/inline under `<Leader>a`) with Anthropic, Codestral, Claude Code, and Gemini CLI adapters
- **Code lens**: native LSP code lens disabled in favor of [lensline.nvim](https://github.com/oribarilan/lensline.nvim) (`<Leader>ue…` to toggle profiles)
- **Window resize**: `<A-Arrow>` via `smart-splits`
- **Move lines**: `<A-j>` / `<A-k>` in normal & visual
- **Macros**: `q` is disabled; record with `Q`, replay with `<C-Q>`
- **Clear search highlight**: `<Esc><Esc>`

## Install

```sh
git clone <this-repo> ~/.config/nvim
nvim                          # lazy.nvim bootstraps on first launch
```

Optional environment:

- `NVIM_THEME` — override the startup colorscheme
- `CODESTRAL_API_KEY`, `GEMINI_API_KEY`, plus Copilot/Anthropic auth for the AI plugins

## Tooling

- `stylua` (`.stylua.toml`), `selene` (`selene.toml`), `cspell` (`cspell.json`) for formatting/linting/spell-check
- `.neoconf.json` for project-local Neovim settings
- `lazy-lock.json` pins plugin versions — commit changes after `:Lazy update`


