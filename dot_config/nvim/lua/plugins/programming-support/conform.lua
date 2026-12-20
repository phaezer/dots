---@type LazySpec
return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      go = { "gofumpt", "goimports" },
      -- You can customize some of the format options for the filetype (:help conform.format)
      rust = { "rustfmt", lsp_format = "fallback" },
      python = { "ruff_format", "ruff_organize_imports", "ruff_fix" },
      -- TODO: replace with biome
      javascript = { "prettierd", "prettier", stop_after_first = true },
      typescript = { "prettierd", "prettier", stop_after_first = true },
      typescriptreact = { "prettierd", "prettier", stop_after_first = true },
      javascriptreact = { "prettierd", "prettier", stop_after_first = true },
      json = { "prettierd", "prettier", stop_after_first = true },
      jsonc = { "prettierd", "prettier", stop_after_first = true },
      zig = { "zigfmt" },
      terraform = { "tofu_fmt" },
      tf = { "tofu_fmt" },
      tofu = { "tofu_fmt" },
      yaml = { "yamlfmt" },
      markdown = { "markdownlint" },
    },
  },
}
