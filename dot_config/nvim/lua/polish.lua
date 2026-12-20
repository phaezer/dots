-- set the colorscheme
vim.cmd("colorscheme " .. (vim.env.NVIM_THEME or "catppuccin-macchiato"))

-- enable mise
require("vim.treesitter.query").add_predicate("is-mise?", function(_, _, bufnr, _)
  local filepath = vim.api.nvim_buf_get_name(tonumber(bufnr) or 0)
  local filename = vim.fn.fnamemodify(filepath, ":t")
  return string.match(filename, ".*mise.*%.toml$") ~= nil
end, { force = true, all = false })

-- globally disable code lens in favor of lensline
vim.lsp.codelens.enable(false)

-- allow hidden buffers
vim.opt.hidden = true

-- 
