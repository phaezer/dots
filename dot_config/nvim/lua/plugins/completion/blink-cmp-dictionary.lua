-- NOTE: provides dictionary completion source for general word completion
---@type LazySpec
return {
  "Kaiser-Yang/blink-cmp-dictionary",
  dependencies = { "nvim-lua/plenary.nvim" },
  lazy = true,
  specs = {
    "saghen/blink.cmp",
    dependencies = "Kaiser-Yang/blink-cmp-dictionary",
    opts = {
      sources = {
        default = { "dictionary" },
        providers = {
          dictionary = {
            module = "blink-cmp-dictionary",
            name = "dictionary",
            min_keyword_length = 3,
            max_items = 5,
            score_offset = -5,
            opts = {
              dictionary_directories = {
                vim.fn.stdpath "config" .. "/words",
              },
            },
          },
        },
      },
    },
  },
}
