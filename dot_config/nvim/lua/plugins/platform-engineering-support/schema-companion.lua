---@type LazySpec
return {
  "cenk1cenk2/schema-companion.nvim",
  enabled = false,
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {},
  specs = {
    {
      "AstroNvim/astrocore",
      opts = {
        mappings = {
          n = {
            ["<leader>ks"] = {
              function() require("schema-companion").select_schema() end,
              desc = "Select schema",
              silent = true,
            },
          },
        },
      },
    },
  },
}
