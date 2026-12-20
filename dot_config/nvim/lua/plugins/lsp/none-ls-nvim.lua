---@type LazySpec
return {
  "nvimtools/none-ls.nvim",
  dependencies = {
    "gbprod/none-ls-shellcheck.nvim",
  },
  opts = function(_, opts)
    local null_ls = require "null-ls"
    -- opts variable is the default configuration table for the setup function call
    -- local null_ls = require "null-ls"

    -- Check supported formatters and linters
    -- https://github.com/nvimtools/none-ls.nvim/tree/main/lua/null-ls/builtins/formatting
    -- https://github.com/nvimtools/none-ls.nvim/tree/main/lua/null-ls/builtins/diagnostics

    -- Only insert new sources, do not replace the existing ones
    -- (If you wish to replace, use `opts.sources = {}` instead of the `list_insert_unique` function)
    opts.sources = require("astrocore").list_insert_unique(opts.sources, {
      -- shellcheck
      require "none-ls-shellcheck.diagnostics",
      require "none-ls-shellcheck.code_actions",
      -- diagnostics
      -- SEE: https://vale.sh/
      null_ls.builtins.diagnostics.buf,
      null_ls.builtins.diagnostics.ansiblelint,
      -- formatters
      null_ls.builtins.formatting.stylua,
      null_ls.builtins.formatting.prettier,
    })
  end,
}
