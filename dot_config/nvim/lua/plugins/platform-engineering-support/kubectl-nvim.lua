-- NOTE: adds kubernetes UI to nvim
---@type LazySpec
return {
  "ramilito/kubectl.nvim",
  version = "2.*",
  build = "make build",
  dependencies = { "saghen/blink.download" },
  opts = {},
  specs = {
    {
      "AstroNvim/astrocore",
      opts = {
        mappings = {
          n = {
            ["<leader>kk"] = {
              function() require("kubectl").toggle { tab = true } end,
              desc = "Toggle kubectl",
            },
          },
        },
      },
    },
  },
}
