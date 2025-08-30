local lsp_utils = require("utils.lsp")

return {
  cmd = { "motoko-lsp", "--stdio" },
  filetypes = { "motoko" },
  root_markers = { "dfx.json", ".git" },
  init_options = {
    formatter = "auto",
  },
  on_attach = lsp_utils.on_attach,
  capabilities = lsp_utils.capabilities(),
}
