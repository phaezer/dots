---@type LazySpec
return {
  "catppuccin/nvim",
  name = "catppuccin",
  opts = {
    flavour = "frappe",
    styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
      comments = { "italic" },
      conditionals = { "italic" },
      loops = { "italic " },
      -- functions = { "bold" },
      -- keywords = { "italic" },
      -- strings = {},
      -- variables = {},
      -- numbers = {},
      -- booleans = { "bold" },
      -- properties = {},
      -- types = { "bold" },
      -- operators = {},
    },
    highlight_overrides = {
      all = function(colors)
        return {
          ["@property"] = { fg = colors.sapphire },
        }
      end,
    },
  },
}
