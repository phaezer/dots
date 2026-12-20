-- NOTE: lsp diagnostics with better styling than default
---@type LazySpec
return {
  "rachartier/tiny-inline-diagnostic.nvim",
  event = "VeryLazy",
  opts = {
    options = {
      use_icons_from_diagnostic = true,
    },
  },
}
