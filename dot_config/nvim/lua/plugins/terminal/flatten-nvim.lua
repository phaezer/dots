-- NOTE: opens nvim files in current nvim session from terminal
---@type LazySpec
return {
  "willothy/flatten.nvim",
  opts = {
    block_for = {
      gitcommit = true,
      gitrebase = true,
    },
    disable_cmd_passthrough = false,
    nest_if_no_args = false,
    nest_if_cmds = false,
    window = {
      open = "current",
      diff = "tab_vsplit",
      focus = "first",
    },
    integrations = {
      kitty = false,
      wezterm = false,
    },
  },
  lazy = false,
  priority = 1001,
}
