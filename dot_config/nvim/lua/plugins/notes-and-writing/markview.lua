-- NOTE: markdown previewer
---@type LazySpec
return {
  "OXY2DEV/markview.nvim",
  specs = {
    {
      "AstroNvim/astrocore",
      opts = {
        mappings = {
          n = {
            ["<leader>jm"] = { "<cmd>Markview toggle<cr>", desc = "Toggle Markview" },
            ["<leader>jM"] = { "<cmd>Markview splitToggle<cr>", desc = "Toggle Markview split" },
          },
        },
      },
    },
  },
  opts = {
    preview = {
      enable = true,
      enable_hybrid_mode = false,
    },
    markdown = {
      list_items = {
        shift_width = 2,
        marker_minus = {
          text = "",
        },
        marker_plus = {
          text = "",
        },
        marker_star = {
          text = "󰓎",
        },
      },
    },
  },
}
