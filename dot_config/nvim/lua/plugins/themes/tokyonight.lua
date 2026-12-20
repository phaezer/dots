---@type LazySpec
return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    style = "storm",
    styles = {
      comments = { italic = true },
      functions = { italic = false },
    },
  },
}
