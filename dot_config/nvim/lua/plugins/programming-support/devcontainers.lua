local prefix = "<leader>kc"

---@type LazySpec
return {
  "https://codeberg.org/esensar/nvim-dev-container",
  cmd = {
    "DevcontainerStart",
    "DevcontainerStop",
    "DevcontainerLogs",
    "DevcontainerEditNearestConfig",
    "DevcontainerAttach",
    "DevcontainerExec",
    "DevcontainerStopAll",
    "DevcontainerRemoveAll",
  },
  opts = {},
  keys = {
    { prefix .. "s", "<cmd>DevcontainerStart<cr>", desc = "Start" },
    { prefix .. "S", "<cmd>DevcontainerStop<cr>", desc = "Stop" },
    { prefix .. "l", "<cmd>DevcontainerLogs<cr>", desc = "Log" },
    { prefix .. "c", "<cmd>DevcontainerEditNearestConfig<cr>", desc = "Config" },
    { prefix .. "a", "<cmd>DevcontainerAttach<cr>", desc = "Attach" },
  },
  dependencies = {
    "AstroNvim/astrocore",
    opts = function(_, opts)
      local maps = opts.mappings
      maps.n[prefix] = { desc = "Dev Containers" }
    end,
  },
}
