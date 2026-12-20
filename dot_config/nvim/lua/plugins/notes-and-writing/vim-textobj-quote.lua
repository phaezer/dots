-- NOTE: used for curly quotes and other typographical niceties
---@type LazySpec
return {
  "preservim/vim-textobj-quote",
  lazy = false,
  specs = {
    {
      "AstroNvim/astrocore",
      opts = {
        mappings = {
          n = {
            ["<leader>je"] = { "<cmd>Educate<cr>", desc = "Enable Educate" },
            ["<leader>jE"] = { "<cmd>NoEducate<cr>", desc = "Disable Educate" },
          },
        },
      },
    },
  },
}
