local hl = require "colors.highlights"

---@type LazySpec
return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      preset = {
        header = [[
  ██████╗ ██╗  ██╗ █████╗ ███████╗███████╗███████╗██████╗
  ██╔══██╗██║  ██║██╔══██╗██╔════╝╚══███╔╝██╔════╝██╔══██╗
  ██████╔╝███████║███████║█████╗    ███╔╝ █████╗  ██████╔╝
  ██╔═══╝ ██╔══██║██╔══██║██╔══╝   ███╔╝  ██╔══╝  ██╔══██╗
  ██║     ██║  ██║██║  ██║███████╗███████╗███████╗██║  ██║
  ╚═╝     ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝╚═╝  ╚═╝]],
      },
    },
    -- SEE: https://github.com/folke/snacks.nvim/blob/main/docs/indent.md
    indent = {
      enabled = true,
      indent = {
        -- char = "│",
        char = "▏",
        only_scope = false,
        only_current = false,
        hl = hl.rainbow.names.indent,
      },
      scope = {
        enabled = true, -- enable highlighting the current scope
        priority = 200,
        char = "▏",
        -- char = "│",
        underline = false, -- underline the start of the scope
        only_current = false, -- only show scope in the current window
        hl = hl.rainbow.names.delimiters,
      },
      chunk = {
        enabled = false,
        priority = 200,
        hl = hl.rainbow.names.delimiters,
        char = {
          -- corner_top = '┌',
          -- corner_bottom = '└',
          corner_top = "╭",
          corner_bottom = "╰",
          horizontal = "─",
          vertical = "│",
          arrow = "─",
        },
      },
      animate = { enabled = false }, -- disable animations
    },
    notifier = {
      enabled = true,
      timeout = 3000, -- 3 seconds
    },
    image = {
      enabled = not vim.g.neovide, -- do not enable if in neovide (until neovide supports images)
      -- image resolving for obsidian
      -- SRC: https://github.com/obsidian-nvim/obsidian.nvim/wiki/Images
      resolve = function(path, src)
        if require("obsidian.api").path_is_note(path) then return require("obsidian.api").resolve_image_path(src) end
      end,
    },
  },
}
