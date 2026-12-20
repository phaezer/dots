---@type LazySpec
return {
  -- NOTE: adds virtual text and completion for requirements and pyoroject files
  {
    "MeanderingProgrammer/py-requirements.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function() require("py-requirements").setup {} end,
  },
}
