-- NOTE: hover adds better context for hovering
---@type LazySpec
return {
  "lewis6991/hover.nvim",
  lazy = true,
  specs = {
    {
      "AstroNvim/astrocore",
      opts = {
        options = { opt = { mousemoveevent = true } },
        mappings = {
          n = {
            K = { function() require("hover").open() end, desc = "Hover cursor" },
            gK = { function() require("hover").select() end, desc = "Hover selection" },
            ["]h"] = { function() require("hover").switch "next" end, desc = "Next hover source" },
            ["[h"] = { function() require("hover").switch "previous" end, desc = "Previous hover source" },
          },
        },
      },
    },
    {
      "AstroNvim/astrolsp",
      opts = { mappings = { n = { K = false } } },
    },
  },
  opts = {
    init = function() require "hover.providers.lsp" end,
  },
}
