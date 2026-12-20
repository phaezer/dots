-- NOTE: better breadcrumbs than heirline
---@type LazySpec
return {
  "Bekaboo/dropbar.nvim",
  event = "UIEnter",
  opts = {
    icons = {
      ui = {
        bar = {
          separator = "  ",
          extends = "󰇘",
        },
        menu = {
          separator = " ",
          indicator = " ",
        },
      },
    },
    sources = {
      path = {
        max_depth = 5,
      },
    },
  },
  specs = {
    {
      "rebelot/heirline.nvim",
      optional = true,
      opts = function(_, opts) opts.winbar = nil end,
    },
    {
      "catppuccin",
      optional = true,
      opts = { integrations = { dropbar = { enabled = true } } },
    },
    {
      "AstroNvim/astrocore",
      opts = {
        mappings = {
          n = {
            ["<Leader>;"] = {
              function() require("dropbar.api").pick() end,
              desc = "Dropbar pick",
            },
            ["[;"] = {
              function() require("dropbar.api").goto_context_start() end,
              desc = "Go to start of current context",
            },
            ["];"] = {
              function() require("dropbar.api").select_next_context() end,
              desc = "Go to next context",
            },
          },
        },
      },
    },
  },
}
