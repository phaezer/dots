-- NOTE: provides highlighting for nested delimiters like parentheses, brackets, and braces in different colors.
---@type LazySpec
return {
  "HiPhish/rainbow-delimiters.nvim",
  lazy = false,
  enabled = true,
  cond = not vim.g.vscode,
  config = function()
    ---@diagnostic disable-next-line: inject-field
    vim.g.rainbow_delimiters = {
      strategy = {
        [""] = "rainbow-delimiters.strategy.global",
        vim = "rainbow-delimiters.strategy.local",
      },
      query = {
        [""] = "rainbow-delimiters",
        -- lua = 'rainbow-blocks',
      },
      priority = {
        [""] = 110,
        lua = 210,
      },
      highlight = require("colors.highlights").rainbow.names.delimiters,
    }
  end,
}
