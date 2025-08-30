local lsp_utils = require("utils.lsp")

return {
  cmd = { "nginx-language-server" },
  filetypes = { "nginx" },
  root_markers = { "nginx.conf", ".git" },
  on_attach = lsp_utils.on_attach,
  capabilities = lsp_utils.capabilities(),
}
