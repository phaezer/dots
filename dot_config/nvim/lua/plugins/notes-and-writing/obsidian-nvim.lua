-- NOTE: adds support for Obsidian vaults, Markdown links, and more

local attachment_folder = "assets"

---@type LazySpec
return {
  "obsidian-nvim/obsidian.nvim",
  event = { "BufReadPre  */obsidian/*.md" },
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "hrsh7th/nvim-cmp", optional = true },
    -- NOTE: allows drag and drop / copy and pasting images
    {
      "hakonharnes/img-clip.nvim",
      event = "VeryLazy",
      opts = {
        default = {
          dir_path = attachment_folder,
          -- Use Obsidian-style links: ![[image.png]] instead of ![](image.png)
          use_absolute_path = false,
          relative_to_current_file = true,
        },
      },
    },
    {
      "folke/snacks.nvim",
      priority = 1000,
      lazy = false,
      opts = {
        -- Enable the image plugin layout
        image = {
          enabled = true,
          doc = {
            enabled = true,
            inline = true,
          },
          -- This hook resolves path issues unique to Obsidian's format ![[Image.png]]
          resolve = function(path, src)
            local api = require "obsidian.api"
            if api.path_is_note(path) then return api.resolve_attachment_path(src) end
          end,
        },
      },
    },
  },
  opts = function(_, opts)
    local astrocore = require "astrocore"
    return astrocore.extend_tbl(opts, {
      legacy_commands = false,
      workspaces = {
        { path = vim.env.HOME .. "/obsidian/notes" },
        { path = vim.env.HOME .. "/obsidian/vault" },
        { path = vim.env.HOME .. "/obsidian/writing" },
      },
      attachments = { folder = attachment_folder },
      open = {
        use_advanced_uri = true,
      },
      finder = (astrocore.is_available "snacks.pick" and "snacks.pick")
        or (astrocore.is_available "telescope.nvim" and "telescope.nvim")
        or (astrocore.is_available "fzf-lua" and "fzf-lua")
        or (astrocore.is_available "mini.pick" and "mini.pick"),

      templates = {
        subdir = "templates",
        date_format = "%Y-%m-%d-%a",
        time_format = "%H:%M",
      },
      daily_notes = {
        folder = "daily",
      },
      frontmatter = {
        enabled = true,
        func = require("obsidian.builtin").frontmatter,
        sort = { "id", "aliases", "tags" },
      },
    })
  end,
}
