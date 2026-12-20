local M = {}

local schema_notify_yamlls = function(bufnr, schemas)
  local bufuri = vim.uri_from_bufnr(bufnr)

  for _, client in ipairs(vim.lsp.get_clients { name = "yamlls" }) do
    local override = {}

    local current_schemas = {}

    if vim.tbl_get(client, "settings", "yaml", "schemas") then
      ---@diagnostic disable-next-line: undefined-field
      current_schemas = client.settings.yaml.schemas
    end

    for u, b in pairs(current_schemas) do
      if b == bufuri then override[u] = false end
    end

    for _, schema in ipairs(schemas) do
      override[schema] = bufuri
    end

    client.settings = vim.tbl_deep_extend("force", client.settings, { yaml = { schemas = override } })
    client:notify("workspace/didChangeConfiguration", { settings = client.settings })
  end
end

local schema_notify_jsonls = function(bufnr, schemas)
  local bufuri = vim.uri_from_bufnr(bufnr)
  for _, client in ipairs(vim.lsp.get_clients { name = "jsonls" }) do
    local override = vim.tbl_map(
      function(schema)
        return {
          fileMatch = { bufuri },
          uri = schema,
        }
      end,
      schemas
    )

    ---@diagnostic disable-next-line: param-type-mismatch
    client:notify("json/schemaAssociations", { override })
    ---@diagnostic disable-next-line: param-type-mismatch
    client:notify("json/schemaContent", {
      vim.tbl_map(function(schema) return schema.uri end, override),
    })
  end
end

local notify_ft_map = {
  yaml = schema_notify_yamlls,
  json = schema_notify_jsonls,
}

local schema_notify = function(schemas)
  local ft = vim.bo.filetype
  local bufnr = vim.api.nvim_get_current_buf()

  notify_ft_map[ft](bufnr, schemas)
end

M.schemas = {}

-- load returns a table of of the format { json = { schemas = { ... list of json schemas ... } } }
M.load = function()
  local schemas = require("schemastore.catalog").json.schemas

  for _, scm in ipairs(schemas) do
    if scm.versions then
      for version, url in pairs(scm.versions) do
        table.insert(M.schemas, {
          name = ("%s@%s"):format(scm.name, version),
          url = url,
        })
      end
    else
      table.insert(M.schemas, scm)
    end
  end
end

M.pick_schema = function(bufnr)
  bufnr = bufnr or vim.api.nvim_get_current_buf()

  vim.ui.select(M.schemas, {
    prompt = "Pick a schema:",
    format_item = function(item) return ("%s (%s)"):format(item.name, item.url) end,
  }, function(item)
    if not item then return end
    schema_notify { item.url }
  end)
end

M.setup = function()
  M.load()
  vim.api.nvim_create_user_command(
    "InjectAnySchema",
    function() schema_notify { "https://www.schemastore.org/any.json" } end,
    {}
  )
  vim.api.nvim_create_user_command("InjectSchema", M.pick_schema, {})
end

return M
