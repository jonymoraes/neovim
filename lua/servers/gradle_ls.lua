local lsp_utils = require("utils.lsp")

local bin_name = "gradle-language-server"
if vim.fn.has("win32") == 1 then
  bin_name = bin_name .. ".bat"
end

return {
  cmd = { bin_name },
  filetypes = { "groovy" },
  root_markers = {
    "settings.gradle",
    "build.gradle",
  },
  init_options = {
    settings = {
      gradleWrapperEnabled = true,
    },
  },
  on_attach = lsp_utils.on_attach,
  capabilities = lsp_utils.capabilities(),
}
