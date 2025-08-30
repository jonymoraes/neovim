local lsp_utils = require("utils.lsp")

return {
  cmd = { "move-analyzer" },
  filetypes = { "move" },
  root_markers = { "Move.toml" },
  on_attach = lsp_utils.on_attach,
  capabilities = lsp_utils.capabilities(),
}
