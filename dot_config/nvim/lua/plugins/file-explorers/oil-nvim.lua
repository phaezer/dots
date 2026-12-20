---@type LazySpec
return {
  "stevearc/oil.nvim",
  cmd = "Oil",
  dependencies = {
    {
      "AstroNvim/astrocore",
      opts = {
        mappings = {
          n = {
            ["<Leader>O"] = { function() require("oil").open() end, desc = "Open folder in Oil" },
            ["go"] = {
              function()
                local path = vim.fn.expand "<cfile>"
                -- Prevent executing on empty spaces
                if path == "" then
                  vim.notify("No path found under cursor", vim.log.levels.WARN)
                  return
                end
                require("oil").open(path)
              end,
              desc = "Open file under cursor oil",
            },
          },
        },
        autocmds = {
          oil_settings = {
            {
              event = "FileType",
              desc = "Disable view saving for oil buffers",
              pattern = "oil",
              callback = function(args) vim.b[args.buf].view_activated = false end,
            },
            {
              event = "User",
              pattern = "OilActionsPost",
              desc = "Close buffers when files are deleted in Oil",
              callback = function(args)
                if args.data.err then return end
                for _, action in ipairs(args.data.actions) do
                  if action.type == "delete" then
                    local _, path = require("oil.util").parse_url(action.url)
                    local bufnr = vim.fn.bufnr(path)
                    if bufnr ~= -1 then require("astrocore.buffer").wipe(bufnr, true) end
                  end
                end
              end,
            },
          },
        },
      },
    },
    {
      "rebelot/heirline.nvim",
      optional = true,
      dependencies = {
        "AstroNvim/astroui",
        opts = { status = { winbar = { enabled = { filetype = { "^oil$" } } } } },
      },
      opts = function(_, opts)
        if opts.winbar then
          local status = require "astroui.status"
          table.insert(opts.winbar, 1, {
            condition = function(self) return status.condition.buffer_matches({ filetype = "^oil$" }, self.bufnr) end,
            status.component.separated_path {
              padding = { left = 2 },
              ---@diagnostic disable-next-line: assign-type-mismatch
              max_depth = false,
              suffix = false,
              path_func = function(self)
                ---@diagnostic disable-next-line: return-type-mismatch
                return require("oil").get_current_dir(self.bufnr)
              end,
            },
          })
        end
      end,
    },
  },
  opts = function()
    local get_icon = require("astroui").get_icon
    return {
      columns = {
        {
          "icon",
          default_file = get_icon "DefaultFile",
          directory = get_icon "FolderClosed",
        },
      },
      keymaps = {
        ["g?"] = { "actions.show_help", mode = "n" },
        ["<CR>"] = "actions.select",
        ["|"] = { "actions.select", mode = "n", opts = { vertical = true } },
        ["/"] = { "actions.select", mode = "n", opts = { horizontal = true } },
        ["T"] = { "actions.select", mode = "n", opts = { tab = true } },
        ["<C-p>"] = "actions.preview",
        ["<C-c>"] = { "actions.close", mode = "n" },
        ["<C-r>"] = "actions.refresh",
        ["-"] = { "actions.parent", mode = "n" },
        ["<BS>"] = { "actions.parent", mode = "n" },
        ["_"] = { "actions.open_cwd", mode = "n" },
        ["`"] = { "actions.cd", mode = "n" },
        ["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
        ["gs"] = { "actions.change_sort", mode = "n" },
        ["gx"] = "actions.open_external",
        ["g."] = { "actions.toggle_hidden", mode = "n" },
        ["H"] = { "actions.toggle_hidden", mode = "n" },
        ["g\\"] = { "actions.toggle_trash", mode = "n" },
      },
    }
  end,
}
