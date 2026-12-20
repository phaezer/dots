local M = {}

function M.fetch_url(url)
  local h = io.popen("curl -s " .. url)
  if h == nil then return nil end

  local rawdata = h:read "all"
  h:close()

  return rawdata
end

function M.fetch_json(url)
  local rawdata = M.fetch_url(url)
  if rawdata == nil then return nil end

  local ok, data = pcall(vim.fn.json_decode, rawdata)
  if not ok then return nil end

  return data
end

function M.fetch_gh_contents(owner, repo, path)
  local url = ("https://api.github.com/repos/%s/%s/contents/%s"):format(owner, repo, path)
  vim.notify(("Fetching GitHub contents from: %s"):format(url), vim.log.levels.INFO)
  local result = M.fetch_json(url)
  return result
end

function M.fetch_gh_download_urls(owner, repo, path)
  local raw_urls = {}
  local result = M.fetch_gh_contents(owner, repo, path)

  if result == nil then return nil end

  for _, item in ipairs(result) do
    if item.type == "file" then table.insert(raw_urls, item.download_url) end
  end

  return raw_urls
end

return M
