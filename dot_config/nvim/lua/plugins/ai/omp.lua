---@type LazySpec
return {
  "rauls-kjarners/omp.nvim",
  event = "VeryLazy",
  config = function() require("omp").setup() end,
  dependencies = {
    { "akinsho/toggleterm.nvim" },
  },
  specs = {
    {
      "AstroNvim/astrocore",
      opts = function(_, opts)
        if not opts.mappings then opts.mappings = {} end
        local prefix = "<Leader>ao"
        -- toggle terminal in horiziontal split with omp
        local Terminal = require("toggleterm.terminal").Terminal
        local omp = Terminal:new {
          cmd = "omp",
          direction = "vertical",
          display_name = "oh my pi",
          id = 314,
        }
        opts.mappings.n[prefix] = { desc = "Oh My Pi" }
        opts.mappings.n[prefix .. "t"] = {
          function() omp:toggle() end,
          desc = "Toggle OMP",
        }
        -- get the (start, end) line numbers of the current visual selection
        local function visual_range()
          local mode = vim.fn.mode()
          if mode:match "[vV\22]" then
            local start_line = vim.fn.getpos("v")[2]
            local end_line = vim.fn.getpos(".")[2]
            if start_line > end_line then
              start_line, end_line = end_line, start_line
            end
            return start_line, end_line
          end
          local line = vim.fn.getpos(".")[2]
          return line, line
        end

        -- send the current line (normal mode) or selected lines (visual mode) to OMP
        opts.mappings.n[prefix .. "l"] = {
          function()
            local line = vim.api.nvim_get_current_line()
            omp:send({ line }, true)
          end,
          desc = "Send line to OMP",
        }
        opts.mappings.v[prefix .. "l"] = {
          function()
            local start_line, end_line = visual_range()
            local lines = vim.fn.getline(start_line, end_line)
            vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "nx", false)
            omp:send(lines, true)
          end,
          desc = "Send selection to OMP",
        }

        -- send a `file:line` reference (normal mode) or `file:start-end` (visual mode) to OMP
        local function send_reference(start_line, end_line)
          local file = vim.fn.expand "%:."
          local ref = start_line == end_line and string.format("%s:%d", file, start_line)
            or string.format("%s:%d-%d", file, start_line, end_line)
          omp:send({ ref }, true)
        end
        opts.mappings.n[prefix .. "r"] = {
          function() send_reference(vim.fn.line ".", vim.fn.line ".") end,
          desc = "Send line reference to OMP",
        }
        opts.mappings.v[prefix .. "r"] = {
          function()
            local start_line, end_line = visual_range()
            vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "nx", false)
            send_reference(start_line, end_line)
          end,
          desc = "Send selection reference to OMP",
        }
      end,
    },
  },
}
