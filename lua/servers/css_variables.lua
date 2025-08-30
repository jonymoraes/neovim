local lsp_utils = require("utils.lsp")

return {
  cmd = { "css-variables-language-server", "--stdio" },
  filetypes = { "css", "scss", "less" },
  root_markers = { "package.json", ".git" },
  settings = {
    cssVariables = {
      lookupFiles = { "**/*.less", "**/*.scss", "**/*.sass", "**/*.css" },
      blacklistFolders = {
        "**/.cache",
        "**/.DS_Store",
        "**/.git",
        "**/.hg",
        "**/.next",
        "**/.svn",
        "**/bower_components",
        "**/CVS",
        "**/dist",
        "**/node_modules",
        "**/tests",
        "**/tmp",
      },
    },
  },
  on_attach = lsp_utils.on_attach,
  capabilities = lsp_utils.capabilities(),
}
