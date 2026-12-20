-- NOTE: visual whitespace provides a way to visualize whitespace characters in the editor, such as spaces, tabs, and newlines.
---@type LazySpec
return {
  "mcauley-penney/visual-whitespace.nvim",
  lazy = true,
  event = "BufEnter",
  opts = {
    enabled = true,
    highlight = { link = "Visual", default = true },
    match_types = {
      space = true,
      tab = true,
      nbsp = true,
      lead = true,
      trail = true,
    },
    list_chars = {
      eol = "󰌑",
      tab = "  ",
      lead = "",
      trail = "",
      extends = "󰄾",
      precedes = "󰄽",
      space = "",
      nbsp = "",
    },
    fileformat_chars = {
      unix = "󰌑",
      mac = "",
      dos = "󰘌",
    },
    ignore = {
      filetypes = {
        "dashboard",
        "neo-tree",
        "snacks_dashboard",
        "Outline",
        "Oil",
      },
      buftypes = {
        "Terminal",
      },
    },
  },
  keys = {
    {
      "<leader>u.",
      function() require("visual-whitespace").toggle() end,
      desc = "toggle visual whitespace",
    },
  },
}
