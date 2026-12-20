return {
  {
    "jay-babu/mason-null-ls.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, { "ansible-lint" })
    end,
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed =
        require("astrocore").list_insert_unique(opts.ensure_installed, { "ansible-lint", "ansible-language-server" })
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, { "ansiblels" })
    end,
  },
  {
    "pearofducks/ansible-vim",
    ft = {
      "yaml",
      "jinja2",
      "yaml.ansible",
      "ansible",
      "ansible_hosts",
    },
    config = function()
      -- Opt-in to Neovim Tree-sitter highlighting for Ansible & Jinja2
      require("ansible").setup()
    end,
  },
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = {
        ["yaml.ansible"] = { "ansible_lint" },
        ansible = { "ansible_lint" },
      },
    },
  },
}
