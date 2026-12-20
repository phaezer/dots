-- NOTE: zen mode for distraction free writing
---@type LazySpec
return {
  "folke/zen-mode.nvim",
  lazy = false,
  opts = {
    plugins = {
      twilight = { enabled = false },
    },
  },
  specs = {
    {
      "AstroNvim/astrocore",
      opts = {
        mappings = {
          n = {
            ["<Leader>Z"] = { "<cmd>ZenMode<cr>", desc = "Zen Mode" },
            ["<C-z>"] = { "<cmd>ZenMode<cr>", desc = "Zen Mode" },
          },
        },
      },
    },
  },
}
