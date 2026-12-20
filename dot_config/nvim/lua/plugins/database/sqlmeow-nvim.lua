---@type LazySpec
return {
  "2giosangmitom/sqmeow.nvim",
  dependencies = { "MunifTanjim/nui.nvim" },
  version = "*",
  build = function()
    -- Downloads the matching release binary; pass 'curl', 'wget', 'powershell' or 'cargo' to choose.
    require("sqmeow").install()
  end,
  opts = {},
  cmd = "Sqmeow",
  keys = {
    { "<leader>$d", "<cmd>Sqmeow toggle<cr>", desc = "Toggle" },
    { "<leader>$c", "<cmd>Sqmeow cancel<cr>", desc = "Cancel" },
    { "<leader>$a", "<cmd>Sqmeow add<cr>", desc = "Add Connection" },
    { "<leader>$s", "<cmd>Sqmeow scratch<cr>", desc = "New Scratchpad" },
  },
}
