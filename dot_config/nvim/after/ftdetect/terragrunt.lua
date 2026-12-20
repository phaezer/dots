vim.filetype.add {
  filename = {
    -- Map exact filenames like 'bashrc' to 'bash'
    ["terragrunt.hcl"] = "terragrunt",
    ["root.hcl"] = "terragrunt",
  },
  -- pattern = {},
}
