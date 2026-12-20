---@type LazySpec
return {
  "rebelot/heirline.nvim",
  opts = function(_, opts)
    local status = require "astroui.status"
    local uv = vim.uv or vim.loop
    uv.new_timer():start( -- timer for updating the time
      (60 - tonumber(os.date "%S")) * 1000, -- offset timer based on current seconds past the minute
      60000, -- update every 60 seconds
      vim.schedule_wrap(function() vim.api.nvim_exec_autocmds("User", { pattern = "UpdateTime", modeline = false }) end)
    )
    opts.statusline = {
      -- default highlight for the entire statusline
      hl = { fg = "fg", bg = "bg" },
      -- each element following is a component in astroui.status module

      -- add the vim mode component
      status.component.mode {
        -- enable mode text with padding as well as an icon before it
        mode_text = {
          icon = { kind = "VimIcon", padding = { right = 1, left = 1 } },
        },
        surround = {
          separator = "mode",
          color = function() return { main = status.hl.mode_bg(), right = "blank_bg" } end,
        },
      },
      status.component.builder {
        { provider = "" },
        surround = {
          separator = "left",
          color = { main = "blank_bg", right = "file_info_bg" },
        },
      },
      status.component.file_info {
        filename = { fallback = "Empty" },
        filetype = false,
        file_read_only = false,
        padding = { right = 1 },
        surround = { separator = "left", condition = false },
      },
      -- add a component for the current git branch if it exists and use no separator for the sections
      status.component.git_branch {
        git_branch = { padding = { left = 1 } },
        surround = { separator = "none" },
      },
      -- add a component for the current git diff if it exists and use no separator for the sections
      status.component.git_diff {
        padding = { left = 1 },
        surround = { separator = "none" },
      },
      status.component.fill(),
      status.component.lsp {
        lsp_client_names = false,
        surround = { separator = "none", color = "bg" },
      },
      status.component.fill(),
      status.component.diagnostics { surround = { separator = "right" }, padding = { right = 1 } },
      status.component.lsp {
        lsp_progress = false,
        padding = { right = 1 },
        surround = { separator = "right" },
      },

      {
        flexible = 1,
        {
          -- define a simple component where the provider is just a folder icon
          status.component.builder {
            -- astronvim.get_icon gets the user interface icon for a closed folder with a space after it
            { provider = require("astroui").get_icon "FolderClosed" },
            -- add padding after icon
            padding = { right = 1 },
            -- set the foreground color to be used for the icon
            hl = { fg = "bg" },
            -- use the right separator and define the background color
            surround = { separator = "right", color = "folder_icon_bg" },
          },
          -- add a file information component and only show the current working directory name
          status.component.file_info {
            -- we only want filename to be used and we can change the fname
            -- function to get the current working directory name
            filename = {
              fname = function(nr) return vim.fn.getcwd(nr) end,
              padding = { left = 1, right = 1 },
            },
            -- disable all other elements of the file_info component
            filetype = false,
            file_icon = false,
            file_modified = false,
            file_read_only = false,
            -- use no separator for this part but define a background color
            surround = {
              separator = "none",
              color = "file_info_bg",
              condition = false,
            },
          },
        },
        {},
      },
      { -- make nav section with icon border
        -- define a custom component with just a file icon
        status.component.builder {
          { provider = require("astroui").get_icon "ScrollText" },
          padding = { right = 1 },
          -- set the icon
          hl = { fg = "bg" },
          surround = {
            separator = "right",
            color = { main = "nav_icon_bg", left = "file_info_bg" },
          },
        },
        status.component.nav {
          percentage = { padding = { right = 1 } },
          ruler = false,
          scrollbar = false,
          surround = { separator = "", color = "file_info_bg" },
        },
      },
      -- clock
      status.component.builder {
        {
          provider = function()
            local time = os.date "%H:%M"
            ---@cast time string
            return status.utils.stylize(time, {
              icon = { kind = "Clock", padding = { right = 1 } }, -- add icon
              padding = { right = 1 }, -- pad the right side
            })
          end,
        },
        update = {
          "ModeChanged",
          pattern = "*:*",
          callback = vim.schedule_wrap(function() vim.cmd.redrawstatus() end),
        },
        hl = status.hl.get_attributes "mode", -- highlight based on mode attributes
        surround = {
          separator = "clock",
          color = { main = status.hl.mode_bg(), left = "file_info_bg" },
        }, -- background highlight based on mode
        init = status.init.update_events {
          { "User", pattern = "UpdateTime", callback = vim.schedule_wrap(function() vim.cmd.redrawstatus() end) },
        },
      },
    }
  end,
}
