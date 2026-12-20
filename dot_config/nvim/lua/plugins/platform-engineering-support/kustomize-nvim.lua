-- NOTE: kustomize helper that includes kubent and kubeconform commands
---@type LazySpec
return {
  "allaman/kustomize.nvim",
  dependencies = { "nvim-neo-tree/neo-tree.nvim" },
  ft = "yaml",
  opts = {
    enable_key_mappings = false,
    enable_lua_snip = false,
    run = {
      validate = {
        cmd = "kubeconform",
        args = {
          "-strict",
          "-schema-location",
          "default",
          "-schema-location",
          "https://raw.githubusercontent.com/datreeio/CRDs-catalog/main/{{.Group}}/{{.ResourceKind}}_{{.ResourceAPIVersion}}.json",
          "-schema-location",
          "https://json.schemastore.org/kustomization.json", -- for kustomize.config.k8s.io/v1beta1 which is not included above
        },
      },
      deprecations = {
        cmd = "kubent",
        args = { "-t", "1.27", "-c=false", "--helm3=false", "-l=error", "-e", "-f" },
      },
    },
  },
  specs = {
    {
      "AstroNvim/astrocore",
      opts = {
        mappings = {
          n = {
            ["<leader>kuv"] = { "<cmd>KustomizeValidate<cr>", desc = "Run kubeconform" },
            ["<leader>kud"] = { "<cmd>KustomizeDepreciations<cr>", desc = "Run kubent" },
            ["<leader>ku"] = { desc = "Kustomize" },
            ["<leader>kub"] = { "<cmd>KustomizeBuild<cr>", desc = "Kustomize Build" },
            ["<leader>kuk"] = { "<cmd>KustomizeListKinds<cr>", desc = "Kustomize List Kinds" },
            ["<leader>kup"] = { "<cmd>KustomizePrintResources<cr>", desc = "Kustomize Print Resources" },
            ["<leader>kul"] = { "<cmd>KustomizeListResources<cr>", desc = "Kustomize List Resources" },
          },
        },
      },
    },
  },
}
