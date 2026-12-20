require("lazy").setup({
  {
    "AstroNvim/AstroNvim",
    version = "^6", -- Remove version tracking to elect for nightly AstroNvim
    import = "astronvim.plugins",
    opts = { -- AstroNvim options must be set here with the `import` key
      mapleader = " ", -- This ensures the leader key must be configured before Lazy is set up
      maplocalleader = ",", -- This ensures the localleader key must be configured before Lazy is set up
      icons_enabled = true, -- Set to false to disable icons (if no Nerd Font is available)
      pin_plugins = nil, -- Default will pin plugins when tracking `version` of AstroNvim, set to true/false to override
      update_notifications = true, -- Enable/disable notification about running `:Lazy update` twice to update pinned plugins
    },
  },
  { import = "community" },
  { import = "plugins/ai" },
  { import = "plugins/astro-nvim" },
  { import = "plugins/database" },
  { import = "plugins/completion" },
  { import = "plugins/editing" },
  { import = "plugins/file-explorers" },
  { import = "plugins/git" },
  { import = "plugins/lsp" },
  { import = "plugins/media" },
  { import = "plugins/notes-and-writing" },
  { import = "plugins/platform-engineering-support" },
  { import = "plugins/programming-support" },
  { import = "plugins/search" },
  { import = "plugins/snippets" },
  { import = "plugins/syntax" },
  { import = "plugins/terminal" },
  { import = "plugins/testing" },
  { import = "plugins/themes" },
  { import = "plugins/ui" },
} --[[@as LazySpec]], {
  -- Configure any other `lazy.nvim` configuration options here
  install = { colorscheme = { "astrotheme", "habamax" } },
  ui = { backdrop = 100 },
  git = { timeout = 5000 }, -- increase git clone timeout, default is 1000 (1 second)
  concurrency = 10, -- limit the number of concurrent tasks
  performance = {
    rtp = {
      -- disable some rtp plugins, add more to your liking
      disabled_plugins = {
        "gzip",
        "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "zipPlugin",
      },
    },
  },
} --[[@as LazyConfig]])
