local ns = vim.api.nvim_create_namespace "yaml_schema_virt"

-- adds virtual text to the buffer with the schema URL for the given buffer
---@param client table
---@param bufnr number
local function request_schema(client, bufnr)
  if not vim.api.nvim_buf_is_valid(bufnr) then return end

  local uri = vim.uri_from_bufnr(bufnr)

  client:request("yaml/get/jsonSchema", { uri = uri }, function(err, result)
    if err or not result then return end

    local items = vim.islist(result) and result or { result }
    if vim.tbl_isempty(items) then return end

    local first = items[1]
    local schema_url = type(first) == "table" and (first.uri or first.url or first.name) or tostring(first)

    if not schema_url or schema_url == "" then return end

    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(bufnr) then return end
      vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)
      vim.api.nvim_buf_set_extmark(bufnr, ns, 0, 0, {
        virt_text = { { " 󰈙 schema: " .. schema_url, "Comment" } },
        virt_text_pos = "eol",
      })
    end)
  end, bufnr)
end

return {
  -- SEE: https://github.com/tepea-code/yaml-schema-router
  cmd = { "yaml-schema-router" },
  filetypes = { "yaml", "yaml.docker-compose", "yaml.gitlab", "yaml.helm-values" },
  root_markers = { ".git" },
  settings = {
    -- https://github.com/redhat-developer/vscode-redhat-telemetry#how-to-disable-telemetry-reporting
    redhat = { telemetry = { enabled = false } },
    -- formatting disabled by default in yaml-language-server; enable it
    yaml = { format = { enable = true } },
  },
  on_attach = function(client, bufnr)
    -- Delay the first request to allow the server to detect the schema
    vim.defer_fn(function() request_schema(client, bufnr) end, 1500)

    vim.api.nvim_create_autocmd(
      { "BufEnter", "BufWritePost" },
      { buffer = bufnr, callback = function() request_schema(client, bufnr) end }
    )
  end,
}

-- return {
--   -- SEE: https://github.com/tepea-code/yaml-schema-router
--   cmd = { "yaml-schema-router" },
--   filetypes = { "yaml", "yaml.docker-compose", "yaml.gitlab", "yaml.helm-values" },
--   root_markers = { ".git" },
--   settings = {
--     -- https://github.com/redhat-developer/vscode-redhat-telemetry#how-to-disable-telemetry-reporting
--     redhat = { telemetry = { enabled = false } },
--     -- formatting disabled by default in yaml-language-server; enable it
--     yaml = { format = { enable = true } },
--   },
-- }
