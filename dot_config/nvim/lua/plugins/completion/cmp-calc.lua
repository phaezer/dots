---@type LazySpec
return {
  "hrsh7th/cmp-calc",
  lazy = true,
  specs = {
    {
      "saghen/blink.cmp",
      dependencies = "hrsh7th/cmp-calc",
      specs = { "Saghen/blink.compat", version = "*", lazy = true, opts = {} },
      opts = {
        sources = {
          default = { "calc" },
          providers = {
            calc = { name = "calc", module = "blink.compat.source", score_offset = -1 },
          },
        },
      },
    },
  },
}
