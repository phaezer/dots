-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- treesitter
    treesitter = {
      highlight = true, -- enable/disable treesitter based highlighting
      indent = true, -- enable/disable treesitter based indentation
      auto_install = true, -- enable/disable automatic installation of detected languages
      ensure_installed = {
        "lua",
        "vim",
        "go",
        "python",
        "bash",
        "rust",
        "markdown",
        "json",
        "yaml",
        "toml",
      },
    },
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 1000, lines = 100000, line_length = 10000 }, -- set global limits for large files for disabling features like treesitter
      autopairs = true, -- enable autopairs at start
      cmp = true, -- enable completion at start
      diagnostics = { virtual_text = false, virtual_lines = false }, -- diagnostic settings on startup
      highlighturl = true, -- highlight URLs at start
      notifications = true, -- enable notifications at start
    },
    -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    diagnostics = {
      virtual_text = false, -- disabled in favor of tiny-inline-diagnostic.nvim
      underline = true,
      -- virtual_lines = true,
    },
    -- passed to `vim.filetype.add`
    filetypes = {},
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        relativenumber = true, -- sets vim.opt.relativenumber
        number = true, -- sets vim.opt.number
        spell = false, -- sets vim.opt.spell
        signcolumn = "yes", -- sets vim.opt.signcolumn to yes
        wrap = false, -- sets vim.opt.wrap
        guicursor = {
          "n-c-sm:block-nCursor",
          "i-ci-ve:ver25-iCursor",
          "v-r-cr-o:hor20-Cursor",
          "t:ver25-blinkon500-blinkoff500-TermCursor",
        },
        breakindent = true,
        ignorecase = true,
        smartcase = true,
        smartindent = true,
        updatetime = 250,
        timeoutlen = 300,
      },
      g = { -- vim.g.<key>
        -- configure global vim variables (vim.g)
        -- NOTE: `mapleader` and `maplocalleader` must be set in the AstroNvim opts or before `lazy.setup`
        -- This can be found in the `lua/lazy_setup.lua` file
      },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      n = {
        -- smart find with leader leader
        ["<Leader><Leader>"] = {
          function() require("snacks").picker.smart() end,
          desc = "Find buffers/recent/files",
        },
        ["<Leader>fT"] = {
          function() Snacks.picker.todo_comments { keywords = { "TODO", "FIX" } } end,
          desc = "Find TODO comments",
        },
        ["<Leader>fN"] = {
          function()
            Snacks.picker.todo_comments {
              keywords = {
                "NOTE",
                "DOC",
                "HACK",
                "PERF",
                "WARN",
                "TEST",
              },
            }
          end,
          desc = "Find NOTE comments",
        },
        ["<Leader>fH"] = {
          function() Snacks.picker.highlights() end,
          desc = "Find highlights",
        },
        -- navigate buffer tabs
        ["]b"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["[b"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },

        -- macro remap
        ["q"] = { "<nop>" },
        ["Q"] = { "q", desc = "record macro" },
        ["<C-Q>"] = { "Q", desc = "replay macro" },

        -- lsp keys
        ["<Leader>."] = {
          function() vim.lsp.buf.code_action() end,
          desc = "LSP code action",
        },

        -- mappings seen under group name "Buffer"
        ["<Leader>bd"] = {
          function()
            require("astroui.status.heirline").buffer_picker(
              function(bufnr) require("astrocore.buffer").close(bufnr) end
            )
          end,
          desc = "Close buffer from tabline",
        },
        ["<Leader>z"] = { desc = "colors" },

        -- move lines
        ["<A-j>"] = { "<cmd> m+ <cr>", desc = "move current line down" },
        ["<A-k>"] = { "<cmd> m-- <cr>", desc = "move current line up" },

        -- write buffer
        ["<A-w>"] = { "<cmd>write<cr>", desc = "write buffer" },

        -- tabs
        ["<Leader>T"] = { desc = "Tabs" },
        ["<Leader>Tt"] = { "<cmd>tabnew<cr>", desc = "New tab" },
        ["<Leader>Tq"] = { "<cmd>tabclose<cr>", desc = "Close tab" },
        ["<Leader>To"] = { "<cmd>tabonly<cr>", desc = "Close other tabs" },
        ["<Leader>Tm"] = { "<cmd>tabmove<cr>", desc = "Move tab" },
        ["<Leader>Tn"] = { "<cmd>tabnext<cr>", desc = "Next tab" },
        ["<Leader>Tp"] = { "<cmd>tabprevious<cr>", desc = "Previous tab" },
        ["<Leader>Tb"] = { "<cmd>tab %<cr>", desc = "Open buffer to new tab" },
        ["<Leader>Ts"] = { "<cmd>tab split<cr>", desc = "Tab split" },

        --  windows
        ["<C-w>["] = {
          function()
            local current_buffer = vim.api.nvim_get_current_buf()
            if vim.fn.tabpagenr "$" > 1 then
              vim.cmd "close" -- Close window in current tab
              vim.cmd "tabnext" -- Move to the next tab
              vim.cmd "vsplit" -- Open a split
              vim.api.nvim_set_current_buf(current_buffer)
            else
              vim.notify("No other tabs to move the window to", vim.log.levels.WARN)
            end
          end,
          desc = "Move window to the next tab",
        },
        ["<C-w>]"] = {
          function()
            local current_buffer = vim.api.nvim_get_current_buf()
            if vim.fn.tabpagenr "$" > 1 then
              vim.cmd "close" -- Close window in current tab
              vim.cmd "tabprevious" -- Move to the previous tab
              vim.cmd "vsplit" -- Open a split
              vim.api.nvim_set_current_buf(current_buffer)
            else
              vim.notify("No other tabs to move the window to", vim.log.levels.WARN)
            end
          end,
          desc = "Move window to the previous tab",
        },
        ["<S-Left>"] = {
          function() require("smart-splits").resize_left() end,
          desc = "Resize window left",
        },
        ["<S-Right>"] = {
          function() require("smart-splits").resize_right() end,
          desc = "Resize window right",
        },
        ["<S-Up>"] = {
          function() require("smart-splits").resize_up() end,
          desc = "Resize window up",
        },
        ["<S-Down>"] = {
          function() require("smart-splits").resize_down() end,
          desc = "Resize window down",
        },

        -- clear highlights
        ["<esc><esc>"] = { "<cmd>noh<cr>", desc = "Clear highlights" },

        -- cursor lines / columns
        ["<Leader>u-"] = {
          function()
            ---@diagnostic disable-next-line: undefined-field
            if vim.opt.cursorline._value == true then
              vim.opt.cursorline = false
            else
              vim.opt.cursorline = true
            end
          end,
          desc = "Toggle cursorline",
        },
        ["<Leader>u:"] = {
          function()
            ---@diagnostic disable-next-line: undefined-field
            if vim.opt.cursorcolumn._value == true then
              vim.opt.cursorcolumn = false
            else
              vim.opt.cursorcolumn = true
            end
          end,
          desc = "Toggle cursorcolumn",
        },

        -- terminal commands
        ["<Leader>tr"] = { "<cmd>ToggleTermSetName<cr>", desc = "Rename Terminal" },
        ["<Leader>ts"] = { "<cmd>TermSelect<cr>", desc = "Select Terminal" },
        ["<Leader>tt"] = { "<cmd>ToggleTerm direction=tab<cr>", desc = "ToggleTerm Tab" },
        ["<Leader>t1"] = { desc = "ToggleTerm 1" },
        ["<Leader>t1v"] = { "<cmd>1ToggleTerm direction=vertical<cr>", desc = "ToggleTerm 1 Vertical" },
        ["<Leader>t1h"] = { "<cmd>1ToggleTerm direction=horizontal<cr>", desc = "ToggleTerm 1 Horizontal" },
        ["<Leader>t1f"] = { "<cmd>1ToggleTerm direction=float<cr>", desc = "ToggleTerm 1 Floating" },
        ["<Leader>t1t"] = { "<cmd>1ToggleTerm direction=tab<cr>", desc = "ToggleTerm 1 Tab" },
        ["<Leader>t2"] = { desc = "ToggleTerm 2" },
        ["<Leader>t2v"] = { "<cmd>2ToggleTerm direction=vertical<cr>", desc = "ToggleTerm 2 Vertical" },
        ["<Leader>t2h"] = { "<cmd>2ToggleTerm direction=horizontal<cr>", desc = "ToggleTerm 2 Horizontal" },
        ["<Leader>t2f"] = { "<cmd>2ToggleTerm direction=float<cr>", desc = "ToggleTerm 2 Floating" },
        ["<Leader>t2t"] = { "<cmd>2ToggleTerm direction=tab<cr>", desc = "ToggleTerm 2 Tab" },
        ["<Leader>t3"] = { desc = "ToggleTerm 3" },
        ["<Leader>t3v"] = { "<cmd>3ToggleTerm direction=vertical<cr>", desc = "ToggleTerm 3 Vertical" },
        ["<Leader>t3h"] = { "<cmd>3ToggleTerm direction=horizontal<cr>", desc = "ToggleTerm 3 Horizontal" },
        ["<Leader>t3f"] = { "<cmd>3ToggleTerm direction=float<cr>", desc = "ToggleTerm 3 Floating" },
        ["<Leader>t4"] = { desc = "ToggleTerm 4" },
        ["<Leader>t4v"] = { "<cmd>4ToggleTerm direction=vertical<cr>", desc = "ToggleTerm 4 Vertical" },
        ["<Leader>t4h"] = { "<cmd>4ToggleTerm direction=horizontal<cr>", desc = "ToggleTerm 4 Horizontal" },
        ["<Leader>t4f"] = { "<cmd>4ToggleTerm direction=float<cr>", desc = "ToggleTerm 4 Floating" },
        ["<Leader>t4t"] = { "<cmd>4ToggleTerm direction=tab<cr>", desc = "ToggleTerm 4 Tab" },
        ["<Leader>t5"] = { desc = "ToggleTerm 5" },
        ["<Leader>t5v"] = { "<cmd>5ToggleTerm direction=vertical<cr>", desc = "ToggleTerm 5 Vertical" },
        ["<Leader>t5h"] = { "<cmd>5ToggleTerm direction=horizontal<cr>", desc = "ToggleTerm 5 Horizontal" },
        ["<Leader>t5f"] = { "<cmd>5ToggleTerm direction=float<cr>", desc = "ToggleTerm 5 Floating" },
        ["<Leader>t5t"] = { "<cmd>5ToggleTerm direction=tab<cr>", desc = "ToggleTerm 5 Tab" },
        ["<Leader>t6"] = { desc = "ToggleTerm 6" },
        ["<Leader>t6v"] = { "<cmd>6ToggleTerm direction=vertical<cr>", desc = "ToggleTerm 6 Vertical" },
        ["<Leader>t6h"] = { "<cmd>6ToggleTerm direction=horizontal<cr>", desc = "ToggleTerm 6 Horizontal" },
        ["<Leader>t6f"] = { "<cmd>6ToggleTerm direction=float<cr>", desc = "ToggleTerm 6 Floating" },
        ["<Leader>t6t"] = { "<cmd>6ToggleTerm direction=tab<cr>", desc = "ToggleTerm 6 Tab" },
        ["<Leader>t7"] = { desc = "ToggleTerm 7" },
        ["<Leader>t7v"] = { "<cmd>7ToggleTerm direction=vertical<cr>", desc = "ToggleTerm 7 Vertical" },
        ["<Leader>t7h"] = { "<cmd>7ToggleTerm direction=horizontal<cr>", desc = "ToggleTerm 7 Horizontal" },
        ["<Leader>t7f"] = { "<cmd>7ToggleTerm direction=float<cr>", desc = "ToggleTerm 7 Floating" },
        ["<Leader>t7t"] = { "<cmd>7ToggleTerm direction=tab<cr>", desc = "ToggleTerm 7 Tab" },
        ["<Leader>t8"] = { desc = "ToggleTerm 8" },
        ["<Leader>t8v"] = { "<cmd>8ToggleTerm direction=vertical<cr>", desc = "ToggleTerm 8 Vertical" },
        ["<Leader>t8h"] = { "<cmd>8ToggleTerm direction=horizontal<cr>", desc = "ToggleTerm 8 Horizontal" },
        ["<Leader>t8f"] = { "<cmd>8ToggleTerm direction=float<cr>", desc = "ToggleTerm 8 Floating" },
        ["<Leader>t8t"] = { "<cmd>8ToggleTerm direction=tab<cr>", desc = "ToggleTerm 8 Tab" },
        ["<Leader>t9"] = { desc = "ToggleTerm 9" },
        ["<Leader>t9v"] = { "<cmd>9ToggleTerm direction=vertical<cr>", desc = "ToggleTerm 9 Vertical" },
        ["<Leader>t9h"] = { "<cmd>9ToggleTerm direction=horizontal<cr>", desc = "ToggleTerm 9 Horizontal" },
        ["<Leader>t9f"] = { "<cmd>9ToggleTerm direction=float<cr>", desc = "ToggleTerm 9 Floating" },
        ["<Leader>t9t"] = { "<cmd>9ToggleTerm direction=tab<cr>", desc = "ToggleTerm 9 Tab" },

        -- showbreak toggle
        ["<Leader>uB"] = {
          function()
            ---@diagnostic disable-next-line: undefined-field
            if vim.opt.showbreak._value == "" then
              vim.opt.showbreak = "↪ "
              vim.notify("Showbreak enabled", vim.log.levels.INFO)
            else
              vim.opt.showbreak = ""
              vim.notify("Showbreak disabled", vim.log.levels.INFO)
            end
          end,
          desc = "Toggle showbreak",
        },
        -- lensline
        ["<Leader>ue"] = { desc = " Lensline" },
        -- Yazi
        ["<Leader>Y"] = { desc = "󱏒 Yazi" },
        -- writing tools
        ["<Leader>j"] = { desc = " Writing Tools" },
        -- platform ops (kubernetes, docker, etc)
        ["<Leader>k"] = { desc = " Platform Tools" },
        -- db tools
        ["<Leader>$"] = { desc = " DB Tools" },
      },

      v = {
        -- indent but keep selection
        ["<"] = { "<gv", desc = "indent left" },
        [">"] = { ">gv", desc = "indent right" },
      },

      i = {
        --use h,j,k,l to nav in insert mode
        ["<A-h>"] = { "<Left>" },
        ["<A-j>"] = { "<Right>" },
        ["<A-k>"] = { "<Up>" },
        ["<A-l>"] = { "<Left>" },
      },

      t = {
        ["<esc><esc>"] = { "<C-\\><C-n>", desc = "Exit terminal mode" },
        ["<A-r>"] = { "<cmd>ToggleTermSetName<cr>", desc = "Set Terminal Name" },
      },
    },
  },
}
