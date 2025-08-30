---@brief
---
--- https://github.com/olrtg/emmet-language-server
---
--- Install with:
--- ```sh
--- npm install -g @olrtg/emmet-language-server
--- ```

return {
  cmd = { "emmet-language-server", "--stdio" },
  filetypes = {
    "astro",
    "css",
    "eruby",
    "html",
    "htmlangular",
    "htmldjango",
    "javascriptreact",
    "less",
    "pug",
    "sass",
    "scss",
    "svelte",
    "templ",
    "typescriptreact",
    "vue",
  },
  root_dir = require("lspconfig.util").root_pattern(".git", "package.json"),
  init_options = {
    html = {
      options = {
        ["bem.enabled"] = true,
      },
    },
  },
}
