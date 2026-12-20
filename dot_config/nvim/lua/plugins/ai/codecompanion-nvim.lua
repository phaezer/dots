local comments = require "lib.comments"

local function implement_todo_from_comment(opts)
  opts = opts or { focus = true }
  local buf = vim.api.nvim_get_current_buf()
  local first, last, body = comments.comment_block(buf)
  local file = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(buf), ":.")
  local prompt = string.format(
    'Implement the TODO in %s (lines %d-%d): "%s". Workflow: '
      .. "1) Run `git status`; if there are uncommitted changes, stop and tell me. "
      .. "2) Create and switch to a new branch named todo/<short-kebab-case-summary> with `git switch -c`. "
      .. "3) Implement the TODO and remove the TODO comment. "
      .. "4) Run the relevant tests/linters. "
      .. "5) Commit with a clear message. Do not push.",
    file,
    first,
    last,
    body
  )

  require("codecompanion").cli(prompt, {
    agent = opts.agent,
    submit = true, -- press Enter for me
    focus = opts.focus or true,
  })
end

-- NOTE: code companion used for CLI / ACP and inline AI gen
---@type LazySpec
return {
  "olimorris/codecompanion.nvim",
  event = "User AstroFile",
  cmd = {
    "CodeCompanion",
    "CodeCompanionActions",
    "CodeCompanionChat",
    "CodeCompanionCmd",
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "OXY2DEV/markview.nvim",
    "ravitemer/mcphub.nvim",
    "vshulcz/deja-vu",
  },
  -- force markview to attach to codecompanion buffers
  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "codecompanion",
      callback = function() vim.cmd [[Markview attach]] end,
    })
  end,
  opts = {
    interactions = {
      inline = {
        adapter = {
          name = "codestral",
          model = "codestral-latest",
        },
      },
      chat = {
        adapter = "anthropic",
      },
      cmd = {
        adapter = "codestral",
        model = "codestral-latest",
      },
      cli = {
        agent = "claude_code",
        agents = {
          claude_code = {
            cmd = "claude",
            args = {},
            description = "Claude Code CLI",
            provider = "terminal",
          },
        },
      },
    },
    adapters = {
      -- TODO: test adapters
      acp = {
        claude_code = function()
          return require("codecompanion.adapters").extend("claude_code", {
            defaults = {
              mcpServers = "inherit_from_config",
            },
          })
        end,
        gemini_cli = function()
          return require("codecompanion.adapters").extend("gemini_cli", {
            commands = {
              default = {
                "--experimental-acp",
              },
            },
            defaults = {
              auth_method = "gemini-api-key",
              timeout = 20000, -- 20 seconds
            },
            env = {
              GEMINI_API_KEY = "GEMINI_API_KEY",
            },
          })
        end,
      },
      http = {
        codestral = function()
          return require("codecompanion.adapters").extend("mistral", {
            env = {
              api_key = "CODESTRAL_API_KEY",
            },
            schema = {
              model = {
                default = "codestral-latest",
              },
            },
          })
        end,
      },
    },
    extensions = {
      deja = { enabled = true },
      mcphub = {
        callback = "mcphub.extensions.codecompanion",
        opts = {
          make_vars = true,
          make_slash_commands = true,
          show_result_in_chat = true,
        },
      },
    },
    skills = {
      opts = {
        chat = {
          enabled = true,
          autoload = { "i-have-adhd" },
        },
      },
    },
  },
  specs = {
    {
      "rebelot/heirline.nvim",
      optional = true,

      opts = function(_, opts)
        opts.statusline = opts.statusline or {}
        local spinner_symbols = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
        local astroui = require "astroui.status.hl"
        table.insert(opts.statusline, {
          static = {
            n_requests = 0,
            spinner_index = 0,
            spinner_symbols = spinner_symbols,
            done_symbol = "✓",
          },
          init = function(self)
            if self._cc_autocmds then return end
            self._cc_autocmds = true
            vim.api.nvim_create_autocmd("User", {
              pattern = "CodeCompanionRequestStarted",
              callback = function()
                self.n_requests = self.n_requests + 1
                vim.cmd "redrawstatus"
              end,
            })
            vim.api.nvim_create_autocmd("User", {
              pattern = "CodeCompanionRequestFinished",
              callback = function()
                self.n_requests = math.max(0, self.n_requests - 1)
                vim.cmd "redrawstatus"
              end,
            })
          end,
          provider = function(self)
            if not package.loaded["codecompanion"] then return nil end
            local symbol
            if self.n_requests > 0 then
              self.spinner_index = (self.spinner_index % #self.spinner_symbols) + 1
              symbol = self.spinner_symbols[self.spinner_index]
            else
              symbol = self.done_symbol
              self.spinner_index = 0
            end
            return ("%d %s"):format(self.n_requests, symbol)
          end,
          hl = function() return astroui.filetype_color() end,
        })
      end,
    },
    { "AstroNvim/astroui", opts = { icons = { CodeCompanion = "󱙺" } } },
    {
      "AstroNvim/astrocore",
      opts = function(_, opts)
        if not opts.mappings then opts.mappings = {} end
        local prefix = "<Leader>aa"
        opts.mappings.n = opts.mappings.n or {}
        opts.mappings.v = opts.mappings.v or {}
        opts.mappings.n[prefix] = { desc = require("astroui").get_icon("CodeCompanion", 1, true) .. "CodeCompanion" }
        opts.mappings.v[prefix] = { desc = require("astroui").get_icon("CodeCompanion", 1, true) .. "CodeCompanion" }
        opts.mappings.v[prefix .. "a"] = { "<cmd>CodeCompanionChat Add<cr>", desc = "Add selection to chat" }
        opts.mappings.n[prefix .. "c"] = { "<cmd>CodeCompanionChat Toggle<cr>", desc = "Toggle chat" }
        opts.mappings.v[prefix .. "c"] = { "<cmd>CodeCompanionChat Toggle<cr>", desc = "Toggle chat" }
        opts.mappings.n[prefix .. "l"] = { "<cmd>CodeCompanionCLI<cr>", desc = "Toggle CLI chat" }
        opts.mappings.v[prefix .. "l"] = { "<cmd>CodeCompanionCLI</cmd>", desc = "Add Selection to CLI chat" }
        opts.mappings.v[prefix .. "b"] = {
          function() return require("codecompanion").cli("#{buffer}", { focus = true }) end,
          desc = "Add buffer to CLI",
        }
        opts.mappings.n[prefix .. "p"] = { "<cmd>CodeCompanionActions<cr>", desc = "Open action palette" }
        opts.mappings.v[prefix .. "p"] = { "<cmd>CodeCompanionActions<cr>", desc = "Open action palette" }
        opts.mappings.v[prefix .. "q"] = { "<cmd>CodeCompanion<cr>", desc = "Open inline assistant" }
        opts.mappings.n[prefix .. "q"] = { "<cmd>CodeCompanion<cr>", desc = "Open inline assistant" }
        opts.mappings.v[prefix .. "?"] = { "<cmd>CodeCompanion /explain<cr>", desc = "Explain selection" }
        opts.mappings.v[prefix .. "f"] = { "<cmd>CodeCompanion /fix<cr>", desc = "Fix selection" }
        opts.mappings.v[prefix .. "l"] =
          { "<cmd>CodeCompanion /lsp<cr>", desc = "Explain LSP diagnostics for the selection" }
        opts.mappings.v[prefix .. "a"] = { "<cmd>CodeCompanionChat Add<cr>", desc = "Add selection to chat" }
        opts.mappings.n[prefix .. "g"] = { desc = "Git" }
        opts.mappings.n[prefix .. "gc"] = {
          "<cmd>CodeCompanion #{buffer} write git commit<cr>",
          desc = "Write git commit using buffer",
        }
        opts.mappings.n[prefix .. "T"] = {
          function() implement_todo_from_comment { agent = "claude_code" } end,
          desc = "Implement TODO from comment",
        }
      end,
    },
    {
      "OXY2DEV/markview.nvim",
      opts = function(_, opts)
        if not opts.preview then opts.preview = {} end
        if not opts.preview.filetypes then opts.preview.filetypes = { "markdown", "quarto", "rmd" } end
        opts.preview.filetypes = require("astrocore").list_insert_unique(
          opts.preview.filetypes,
          { "codecompanion", "codecompanion_chat_input" }
        )
      end,
    },
  },
}
