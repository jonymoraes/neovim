local lsp_utils = require("utils.lsp")

return {
  cmd = { "sqls" },
  filetypes = { "sql", "mysql" },
  root_markers = { "config.yml" },
  settings = {},
  on_attach = lsp_utils.on_attach,
  capabilities = lsp_utils.capabilities(),
}
