-- NOTE: adds support for editing SOPS encrypted files
---@type LazySpec
return {
  "atmask/sops.nvim",
  ft = { "yaml", "json" },
  opts = {
    auto_decrypt = false,
    auto_encrypt = false,
  },
}
