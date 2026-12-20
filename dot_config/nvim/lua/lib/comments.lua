local M = {}

---Returns true if in visual or visual block mode
M.is_visual_mode = function()
  local mode = vim.fn.mode()
  -- "\22" is the escaped code for <C-v> (visual block mode)
  return mode == "v" or mode == "V" or mode == "\22"
end

---Returns the comment prefix
M.comment_prefix = function()
  local left = (vim.bo.commentstring or ""):match "^(.-)%%s" or ""
  return vim.trim(left)
end

-- Treesitter first (language-agnostic), commentstring as fallback.
M.is_comment = function(buf, lnum)
  local line = vim.api.nvim_buf_get_lines(buf, lnum - 1, lnum, false)[1] or ""
  local col = line:find "%S"
  if not col then return false end
  local ok, node = pcall(vim.treesitter.get_node, { bufnr = buf, pos = { lnum - 1, col - 1 } })
  if ok and node then return node:type():find "comment" ~= nil end
  local p = M.comment_prefix()
  return p ~= "" and vim.startswith(vim.trim(line), p)
end

---Returns the comment block start, end, and body text
---@param buf number the buffer id
M.comment_block = function(buf)
  local lnum = vim.fn.line "."
  if not M.is_comment(buf, lnum) then return nil end
  local first, last, max = 0, 0, 0

  if M.is_visual_mode() then
    first, last = vim.fn.line "v", lnum
    if first > last then
      first, last = last, first
    end
  else
    first, last, max = lnum, lnum, vim.api.nvim_buf_line_count(buf)
    while first > 1 and M.is_comment(buf, first - 1) do
      first = first - 1
    end
    while last < max and M.is_comment(buf, last + 1) do
      last = last + 1
    end

    if not first then return vim.notify("Cursor is not on a comment", vim.log.levels.WARN) end
  end

  -- Strip comment markers and join into ONE line
  local prefix, parts = M.comment_prefix(), {}
  for _, l in ipairs(vim.api.nvim_buf_get_lines(buf, first - 1, last, false)) do
    l = vim.trim(l)
    if prefix ~= "" and vim.startswith(l, prefix) then l = vim.trim(l:sub(#prefix + 1)) end
    l = l:gsub("^%*+%s*", "")
    if l ~= "" and l ~= "*/" then table.insert(parts, l) end
  end

  local text = table.concat(parts, " ")

  return first, last, text
end

return M
