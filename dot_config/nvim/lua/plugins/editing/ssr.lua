---@type LazySpec
return {
  "cshuaimin/ssr.nvim",
  opts = {},
  -- stylua: ignore
  keys = {
    { "<leader>sr", function() require("ssr").open() end, desc = "Structural" },
  },
}
