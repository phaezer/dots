local comments = require "lib.comments"
local prefix = "<leader>al"

local function implement_todo_from_comment()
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

  local ok, terminal = pcall(require, "claudecode.terminal")
  if not ok or not terminal.send_to_terminal then
    return vim.notify("claudecode.terminal.send_to_terminal unavailable; update the plugin", vim.log.levels.ERROR)
  end
  terminal.send_to_terminal(prompt)
end

---@type LazySpec
return {
  "coder/claudecode.nvim",
  dependencies = {
    "folke/snacks.nvim",
    {
      "AstroNvim/astrocore",
      opts = function(_, opts)
        local maps = opts.mappings
        maps.n[prefix] = { desc = "Claude Code" }
      end,
    },
  },
  config = true,
  -- `cmd` lets lazy.nvim create command stubs that load the plugin on first use,
  -- so `:ClaudeCode` and friends work on a fresh start. Without it, a keys-only
  -- spec defers loading until a <leader>a* mapping is pressed and the commands
  -- would not exist yet.
  cmd = {
    "ClaudeCode",
    "ClaudeCodeFocus",
    "ClaudeCodeSelectModel",
    "ClaudeCodeAdd",
    "ClaudeCodeSend",
    "ClaudeCodeTreeAdd",
    "ClaudeCodeStatus",
    "ClaudeCodeStart",
    "ClaudeCodeStop",
    "ClaudeCodeOpen",
    "ClaudeCodeClose",
    "ClaudeCodeDiffAccept",
    "ClaudeCodeDiffDeny",
    "ClaudeCodeCloseAllDiffs",
  },
  keys = {
    { prefix .. "c", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    { prefix .. "f", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
    { prefix .. "r", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
    { prefix .. "C", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
    { prefix .. "m", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
    { prefix .. "b", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
    { prefix .. "a", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Add Selection to Claude" },
    {
      prefix .. "T",
      function() implement_todo_from_comment() end,
      mode = "v",
      desc = "Complete TODO comment",
    },
    {
      prefix .. "f",
      "<cmd>ClaudeCodeTreeAdd<cr>",
      desc = "Add file to Claude",
      ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw", "snacks_picker_list" },
    },
    -- Diff management
    { prefix .. "y", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
    { prefix .. "n", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
  },
}
