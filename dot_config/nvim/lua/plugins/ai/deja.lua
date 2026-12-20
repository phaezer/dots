---@type LazySpec
return {
  "vshulcz/deja-vu",
  config = function()
    require("deja").setup {
      picker = "snacks",
      limit = 40,
      project_scoped = false,
      keymaps = false, -- <leader>dr, <leader>dl, <leader>db, <leader>dh, <leader>df
    }
  end,
}
