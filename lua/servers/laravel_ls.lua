local lsp_utils = require("utils.lsp")

return {
  cmd = { "laravel-ls" },
  filetypes = { "php", "blade" },
  root_markers = { "artisan" },
  on_attach = lsp_utils.on_attach,
  capabilities = lsp_utils.capabilities(),
}
