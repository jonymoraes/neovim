local lsp_utils = require("utils.lsp")

return {
  cmd = { "vscode-json-language-server", "--stdio" },
  filetypes = { "json", "jsonc" },
  init_options = {
    provideFormatter = true,
  },
  root_markers = { ".git" },
  on_attach = lsp_utils.on_attach,
  capabilities = (function()
    local caps = lsp_utils.capabilities()
    caps.textDocument.completion.completionItem.snippetSupport = true
    return caps
  end)(),
}
