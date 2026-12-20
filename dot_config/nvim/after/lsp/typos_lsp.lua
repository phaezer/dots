return {
  cmd = { "typos-lsp" },
  cmd_env = { RUST_LOG = "typos_lsp=error" },
  init_options = {
    -- config = "~/.config/typos.toml",
    diagnosticSeverity = "Info",
  },
}
