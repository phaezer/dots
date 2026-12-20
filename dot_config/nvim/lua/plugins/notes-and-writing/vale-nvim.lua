-- NOTE: wrapper for vale.io
---@type LazySpec
return {
  "marcelofern/vale.nvim",
  specs = {
    {
      "AstroNvim/astrocore",
      opts = {
        mappings = {
          n = { ["<leader>jv"] = { "<cmd>Vale<cr>", desc = "Run Vale" } },
        },
      },
    },
  },
  cmd = { "Vale" },
  opts = {
    vale_config_path = "$HOME/.config/vale/vale.ini",
  },
}
