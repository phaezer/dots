-- NOTE: highlights other uses of the word under the cursor
---@type LazySpec
return {
  "RRethy/vim-illuminate",
  config = function()
    require("illuminate").configure {
      delay = 100,
      filetypes_denylist = {
        "noice",
        "dirbuf",
        "dirvish",
        "fugitive",
        "Outline",
        "Oil",
        "neo-tree",
        "snacks_dashboard",
      },
    }
  end,
}
