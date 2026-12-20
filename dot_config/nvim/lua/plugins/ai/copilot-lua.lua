---@type LazySpec
return {
  "zbirenbaum/copilot.lua",
  cmd = "Copilot",
  event = "User AstroFile",
  opts = {
    suggestion = { auto_trigger = true, debounce = 150 },
    filetypes = {
      yaml = true,
      markdown = true,
    },
  },
  dependencies = {
    "AstroNvim/astrocore",
    opts = function(_, opts)
      local maps = opts.mappings
      maps.n["P"] = { desc = " Copilot" }
      maps.v["P"] = { desc = " Copilot" }
    end,
  },
}
