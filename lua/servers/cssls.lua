local lsp_utils = require("utils.lsp")

return {
  cmd = { "vscode-css-language-server", "--stdio" },
  filetypes = { "css", "scss", "less" },
  init_options = { provideFormatter = true },
  root_markers = { "package.json", ".git" },

  capabilities = vim.tbl_deep_extend("force", lsp_utils.capabilities(), {
    textDocument = {
      completion = {
        completionItem = {
          snippetSupport = true,
        },
      },
    },
  }),

  settings = {
    css = {
      validate = true,
      lint = {
        unknownAtRules = "ignore",
        invalidConfigPath = "ignore",
      },
    },
    scss = {
      validate = true,
      lint = {
        unknownAtRules = "ignore",
        invalidConfigPath = "ignore",
      },
    },
    less = {
      validate = true,
      lint = {
        unknownAtRules = "ignore",
        invalidConfigPath = "ignore",
      },
    },
  },

  on_attach = lsp_utils.on_attach,
}
