-- do not add empty lines to registry
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    if vim.v.event.operator == "d" and vim.fn.getline "." == "" then vim.fn.setreg('"', "") end
  end,
})

-- TODO: add autocommand that adds virtualtext to top of yaml or json file with detected schema
-- -- 1. Create or get a namespace
-- local ns_id = vim.api.nvim_create_namespace("my_top_text")
--
-- -- 2. Set the extmark at the very first line (row 0, col 0)
-- vim.api.nvim_buf_set_extmark(0, ns_id, 0, 0, {
--   virt_lines = {
--     { { " This is top-of-file virtual text ", "Comment" } }
--   },
--   virt_lines_above = true, -- Ensures text appears ABOVE the line
-- })
--
-- vim.api.nvim_create_autocmd("LspAttach", {
--   callback = function(args)
--     local client = vim.lsp.get_client_by_id(args.data.client_id)
--     if client == nil then return end
--     -- if client is yaml or json lsp
--     if client.name == "yamlls" or client.name == "jsonls" then
--       vim.api.nvim_buf_set_extmark(args.buf, 0, 0, 0, {
--         virt_text = { { "Schema validation enabled", "Comment" } },
--         virt_text_pos = "overlay",
--       })
--     end
--   end,
-- })
