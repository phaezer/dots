-- NOTE: adds wraps at a specific column

local function toggle_wrapwidth()
  vim.g.wrapwidth_enabled = not vim.g.wrapwidth_enabled
  if vim.g.wrapwidth_enabled then
    vim.cmd "Wrapwidth 75"
    vim.opt.wrap = true
    vim.notify("Writing specificoftwraps enabled", vim.log.levels.INFO)
  else
    vim.cmd "Wrapwidth -1"
    vim.opt.wrap = false
    vim.notify("Writing specificoftwraps disabled", vim.log.levels.INFO)
  end
end

---@type LazySpec
return {
  "rickhowe/wrapwidth",
  specs = {
    {
      "AstroNvim/astrocore",
      opts = {
        mappings = {
          n = {
            ["<leader>jw"] = { toggle_wrapwidth, desc = "Toggle soft wraps for writing" },
          },
        },
      },
    },
  },
}
