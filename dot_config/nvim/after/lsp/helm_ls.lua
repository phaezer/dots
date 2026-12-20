-- SEE: https://github.com/cenk1cenk2/schema-companion.nvim
return {
  settings = {
    ["helm-ls"] = {
      logLevel = "info",
      valuesFiles = {
        mainValuesFile = "values.yaml",
        lintOverlayValuesFile = "values.lint.yaml",
        additionalValuesFilesGlobPattern = "values*.yaml",
      },
      helmLint = {
        enabled = true,
        ignoredMessages = {},
      },
      yamlls = {
        enabled = true,
        -- SEE: https://github.com/tepea-code/yaml-schema-router
        -- SEE: https://www.reddit.com/r/neovim/comments/1rae5sa/comment/o6yo883/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button
        path = "yaml-schema-router",
        enabledForFilesGlob = "*.{yaml,yml}",
        diagnosticsLimit = 50,
        showDiagnosticsDirectly = false,
        initTimeoutSeconds = 5,
        config = {
          schemas = { kubernetes = "templates/**" },
          completion = true,
          hover = true,
        },
      },
    },
  },
}
