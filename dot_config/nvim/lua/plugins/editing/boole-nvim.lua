-- NOTE: adds additional mappings to CTRL-A, CTRL-X for toggling booleans and more
---@type LazySpec
return {
  "nat-418/boole.nvim",
  lazy = false,
  opts = {
    mappings = {
      increment = "<C-a>",
      decrement = "<C-x>",
    },
  },
}
