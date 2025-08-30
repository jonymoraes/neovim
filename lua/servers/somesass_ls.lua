local lsp_utils = require("utils.lsp")

local function custom_on_publish_diagnostics(err, result, ctx)
  if not result or not result.diagnostics then
    return
  end
  local filtered = {}
  for _, diag in ipairs(result.diagnostics) do
    if not diag.message:match("Unknown at rule @tailwind") then
      table.insert(filtered, diag)
    end
  end
  result.diagnostics = filtered
  vim.lsp.diagnostic.on_publish_diagnostics(err, result, ctx)
end

return {
  cmd = { "some-sass-language-server", "--stdio" },
  filetypes = { "scss", "sass" },
  root_markers = { ".git", "package.json" },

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
    somesass = {
      suggestAllFromOpenDocument = true,
    },
    scss = {
      validate = true,
      lint = {
        unknownAtRules = "ignore",
        invalidConfigPath = "ignore",
      },
    },
  },

  on_attach = lsp_utils.on_attach,

  handlers = {
    ["textDocument/publishDiagnostics"] = custom_on_publish_diagnostics,
  },
}
