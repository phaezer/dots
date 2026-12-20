-- NOTE: provides directory completion
---@type LazySpec
return {
  "mikavilpas/blink-ripgrep.nvim",
  lazy = true,
  specs = {
    "saghen/blink.cmp",
    dependencies = "hmikavilpas/blink-ripgrep.nvim",
    opts = {
      sources = {
        default = { "ripgrep" },
        providers = {
          ripgrep = {
            module = "blink-ripgrep",
            name = "Ripgrep",
            min_keyword_length = 3,
            max_items = 3,
            opts = { project_root_marker = { ".git", "package.json", ".root", "go.mod" } },
          },
        },
      },
    },
  },
}
