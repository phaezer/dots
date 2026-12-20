--- NOTE: provides a diagraph picker

local function pick_diagraph()
  local picker = require "digraph-picker"
  picker.insert_digraph()
end

---@type LazySpec
return {
  "srackham/digraph-picker.nvim",
  dependencies = {
    "nvim-telescope/telescope.nvim",
  },
  lazy = false,
  version = "*",
  config = function()
    local picker = require "digraph-picker"
    picker.setup()
  end,
  specs = {
    "astrocommunity/astrocore",
    opts = {
      mappings = {
        n = {
          ["<Leader>fd"] = { pick_diagraph, desc = "Find Digraph" },
          ["<C-k><C-k>"] = { pick_diagraph, desc = "Find Digraph" },
        },
        i = { ["<C-k><C-k>"] = { pick_diagraph, desc = "Find Digraph" } },
      },
    },
  },
}
