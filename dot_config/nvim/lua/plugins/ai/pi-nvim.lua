-- NOTE: A Neovim plugin for interacting with pi - the minimal cli agent.
---@type LazySpec
return {
  -- TODO: setup pi
  "pablopunk/pi.nvim",
  enabled = true,
  opts = {
    provider = "anthropic",
    model = "claude-haiku-4-5",
    thinking = "minimal", -- be careful, thinking is time-consuming, it's not a great experience if you want simplicity
    tools = { "bash" },
    context = {
      max_bytes = 24000,
      ask = {
        surrounding_lines = 80,
      },
      selection = {
        surrounding_lines = 40,
      },
      diagnostics = {
        enabled = false,
      },
    },
    skills = true,
    extensions = true,
    session = false,
  },
  specs = {
    {
      "AstroNvim/astrocore",
      opts = function(_, opts)
        if not opts.mappings then opts.mappings = {} end
        local prefix = "<Leader>ap"
        opts.mappings.n = opts.mappings.n or {}
        opts.mappings.v = opts.mappings.v or {}
        opts.mappings.n[prefix] = { desc = " pi" }
        opts.mappings.v[prefix] = { desc = " pi" }
        opts.mappings.n[prefix .. "a"] = { "<cmd>PiAsk<cr>", desc = "ask pi" }
        opts.mappings.v[prefix .. "a"] = { "<cmd>PiAsk<cr>", desc = "ask pi (selection)" }
      end,
    },
  },
}
