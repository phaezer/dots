-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

---@type LazySpec
return {
  "AstroNvim/astrocommunity",
  -- programming
  { import = "astrocommunity.pack.lua" },
  { import = "astrocommunity.pack.nix" },
  { import = "astrocommunity.pack.go" },
  { import = "astrocommunity.pack.golangci-lint" },
  -- { import = "astrocommunity.pack.ansible" },
  { import = "astrocommunity.pack.python" },
  { import = "astrocommunity.pack.rust" },
  { import = "astrocommunity.pack.bash" },
  { import = "astrocommunity.pack.terraform" },
  { import = "astrocommunity.pack.typescript" },
  { import = "astrocommunity.pack.sql" },
  { import = "astrocommunity.pack.toml" },
  -- { import = "astrocommunity.pack.yaml" },
  -- { import = "astrocommunity.pack.json" },
  { import = "astrocommunity.pack.html-css" },
  { import = "astrocommunity.pack.prettier" },
  -- { import = "astrocommunity.programming-language-support.kulala-nvim" },
  -- { import = "astrocommunity.pack.rainbow-delimiter-indent-blankline" },
  -- editing
  { import = "astrocommunity.editing-support.conform-nvim" },
  { import = "astrocommunity.editing-support.nvim-treesitter-context" },
  { import = "astrocommunity.editing-support.treesj" },
  { import = "astrocommunity.editing-support.yanky-nvim" },
  { import = "astrocommunity.editing-support.undotree" },
  { import = "astrocommunity.editing-support.refactoring-nvim" },
  { import = "astrocommunity.editing-support.rustowl" },
  -- { import = "astrocommunity.editing-support.mini-operators" },
  -- { import = "astrocommunity.editing-support.nvim-context-vt" },

  -- completion
  -- { import = "astrocommunity.completion.blink-cmp" },
  -- { import = "astrocommunity.completion.copilot-lua" },
  -- { import = "astrocommunity.completion.blink-copilot" },
  { import = "astrocommunity.completion.cmp-spell" },
  { import = "astrocommunity.completion.cmp-git" },
  -- git
  { import = "astrocommunity.pack.diff-keybindings" },
  { import = "astrocommunity.git.neogit" },
  { import = "astrocommunity.git.diffview-nvim" },
  { import = "astrocommunity.git.gitgraph-nvim" },
  { import = "astrocommunity.git.gist-nvim" },
  -- diagnostics
  { import = "astrocommunity.diagnostics.lsp_lines-nvim" },
  { import = "astrocommunity.diagnostics.trouble-nvim" },
  -- snippets
  { import = "astrocommunity.snippet.nvim-snippets" },
  -- bars-and-lines
  { import = "astrocommunity.bars-and-lines.vim-illuminate" },
  -- comments
  { import = "astrocommunity.comment.mini-comment" },
  -- color
  { import = "astrocommunity.color.ccc-nvim" },
  -- motions
  { import = "astrocommunity.motion.mini-ai" },
  { import = "astrocommunity.motion.mini-surround" },
  { import = "astrocommunity.motion.flash-nvim" },
  -- files
  { import = "astrocommunity.file-explorer.oil-nvim" },
  { import = "astrocommunity.file-explorer.yazi-nvim" },
  -- ai
  { import = "astrocommunity.ai.copilotchat-nvim" },
  -- docker
  { import = "astrocommunity.docker.lazydocker" },
  -- themes
  { import = "astrocommunity.colorscheme.catppuccin" },
  { import = "astrocommunity.colorscheme.nightfox-nvim" },
  { import = "astrocommunity.colorscheme.tokyonight-nvim" },
  -- recipes
  { import = "astrocommunity.recipes.vscode-icons" },
  { import = "astrocommunity.recipes.diagnostic-virtual-lines-current-line" },
  -- { import = "astrocommunity.recipes.heirline-nvchad-statusline" },
  { import = "astrocommunity.recipes.heirline-vscode-winbar" },
  -- text / latex / markdown
  { import = "astrocommunity.pack.markdown" },
  { import = "astrocommunity.markdown-and-latex.markview-nvim" },
  { import = "astrocommunity.markdown-and-latex.vimtex" },
  { import = "astrocommunity.note-taking.venn-nvim" },
  -- split and windows
  { import = "astrocommunity.split-and-window.windows-nvim" },
  -- media
  -- { import = "astrocommunity.media.img-clip-nvim" },
  { import = "astrocommunity.media.image-nvim" },
  -- search
  { import = "astrocommunity.search.nvim-spectre" },
}
