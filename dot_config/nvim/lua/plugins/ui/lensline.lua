local default_profile = {
  name = "default",
  providers = { -- Array format: order determines display sequence
    {
      name = "usages",
      enabled = true, -- enable usages provider by default (replaces references)
      -- include = { 'refs' }, -- refs-only setup to match references provider behavior
      breakdown = true, -- false = aggregate count, true = breakdown by type
      show_zero = false, -- show zero counts when LSP supports the capability
      labels = {
        refs = "refs",
        impls = "impls",
        defs = "defs",
        usages = "usages",
      },
      icon_for_single = "󰌹 ", -- icon when only one attribute or aggregate display
      inner_separator = ", ", -- separator between breakdown items
    },
    {
      name = "last_author",
      enabled = true, -- enabled by default with caching optimization
      cache_max_files = 50, -- maximum number of files to cache blame data for (default: 50)
    },
    {
      name = "diagnostics",
      enabled = true, -- Must be explicitly enabled
      min_level = "ERROR", -- Only show errors
    },
    {
      name = "complexity",
      enabled = true,
      min_level = "M",
    },
  },
  style = {
    separator = "  ", -- separator between all lens attributes
    highlight = "Comment", -- highlight group for lens text
    prefix = "  ", -- prefix before lens content
    placement = "above", -- "above" | "inline" - where to render lenses (consider prefix = "" for inline)
    use_nerdfont = true, -- enable nerd font icons in built-in providers
    render = "all", -- "all" | "focused" (only active window's focused function)
  },
}

---@type LazySpec
return {
  "oribarilan/lensline.nvim",
  cond = not vim.g.vscode,
  event = "LspAttach",
  dependencies = {
    "folke/which-key.nvim",
  },
  opts = {
    -- Profile configuration (first profile used as default)
    -- Note: omitting 'providers' or 'style' in a profile inherits defaults
    -- You can also override just specific properties (e.g., style = { placement = "inline" })
    profiles = {
      default_profile,
      -- You can define additional profiles here and switch between them at runtime
      vim.tbl_deep_extend("force", default_profile, {
        name = "inline",
        style = { placement = "inline", prefix = "" },
      }),
      vim.tbl_deep_extend("force", default_profile, {
        name = "focused",
        style = { render = "focused" },
      }),
      vim.tbl_deep_extend("force", default_profile, {
        name = "diagnostics_only",
        providers = {
          {
            name = "diagnostics",
            enabled = true,
            min_level = "WARN",
          },
        },
      }),
      vim.tbl_deep_extend("force", default_profile, {
        name = "inline_focused",
        style = {
          render = "focused",
          placement = "inline",
          prefix = "",
        },
      }),
    },
    -- global settings (apply to all profiles)
    limits = {
      -- exclude = {
      -- file patterns that lensline will not process for lenses
      -- see config.lua for extensive list of default patterns
      -- },
      exclude_append = {}, -- additional patterns to append to exclude list (empty by default)
      exclude_gitignored = true, -- respect .gitignore by not processing ignored files
      max_lines = 1000, -- process only first N lines of large files
      max_lenses = 70, -- skip rendering if too many lenses generated
    },
    debounce_ms = 500, -- unified debounce delay for all providers
    focused_debounce_ms = 150, -- debounce delay for focus tracking in focused mode
    silence_lsp = true, -- suppress noisy LSP log messages (e.g., Pyright reference spam)
    debug_mode = false, -- enable debug output for development, see CONTRIBUTE.md
  },
  keys = {
    { "<Leader>uel", "<cmd>LenslineToggleView<cr>", desc = "Toggle lensline view" },
    { "<Leader>uee", "<cmd>LenslineToggleEngine<cr>", desc = "Toggle lensline engine" },
    {
      "<Leader>uea",
      function() require("lensline").switch_profile "default" end,
      desc = "Toggle lensline above",
    },
    {
      "<Leader>uef",
      function() require("lensline").switch_profile "focused" end,
      desc = "Toggle lensline focused",
    },
    {
      "<Leader>uex",
      function() require("lensline").switch_profile "diagnostics_only" end,
      desc = "Toggle lensline diagnostics only",
    },

    {
      "<Leader>uei",
      function() require("lensline").switch_profile "inline" end,
      desc = "Toggle lensline inline",
    },
    {
      "<Leader>ueo",
      function() require("lensline").switch_profile "inline_focused" end,
      desc = "Toggle lensline inline focused",
    },
  },
}
