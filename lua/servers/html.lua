local lsp_utils = require("utils.lsp")

return {
  cmd = { "vscode-html-language-server", "--stdio" },
  filetypes = { "html", "templ", "hbs" },
  root_markers = { "package.json", ".git" },
  settings = {},
  init_options = {
    provideFormatter = true,
    embeddedLanguages = { css = true, javascript = true },
    configurationSection = { "html", "css", "javascript" },
  },
  on_attach = lsp_utils.on_attach,
  capabilities = (function()
    local capabilities = lsp_utils.capabilities()
    capabilities.textDocument.completion.completionItem.snippetSupport = true
    return capabilities
  end)(),
}
