---@type LazySpec
return {
  "nvim-treesitter/nvim-treesitter-context",
  opts = {
    -- if in neovide use multiwindow for blur effect
    multiwindow = vim.g.neovide,
    line_numbers = true,
  },
}
