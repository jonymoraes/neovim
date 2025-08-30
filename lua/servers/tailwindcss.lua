local util = require("lspconfig.util")

return {
  cmd = { "tailwindcss-language-server", "--stdio" },
  filetypes = {
    -- HTML
    "aspnetcorerazor",
    "astro",
    "astro-markdown",
    "blade",
    "clojure",
    "django-html",
    "htmldjango",
    "edge",
    "eelixir",
    "elixir",
    "ejs",
    "erb",
    "eruby",
    "gohtml",
    "gohtmltmpl",
    "haml",
    "handlebars",
    "hbs",
    "html",
    "htmlangular",
    "html-eex",
    "heex",
    "jade",
    "leaf",
    "liquid",
    "markdown",
    "mdx",
    "mustache",
    "njk",
    "nunjucks",
    "php",
    "razor",
    "slim",
    "twig",

    -- CSS
    "css",
    "less",
    "postcss",
    "sass",
    "scss",
    "stylus",
    "sugarss",

    -- JavaScript / TypeScript
    "javascript",
    "javascriptreact",
    "reason",
    "rescript",
    "typescript",
    "typescriptreact",

    -- Frameworks
    "vue",
    "svelte",
    "templ",
  },
  settings = {
    tailwindCSS = {
      validate = true,
      lint = {
        unknownAtRules = "ignore",
        cssConflict = "warning",
        invalidApply = "ignore",
        invalidScreen = "error",
        invalidVariant = "error",
        invalidConfigPath = "ignore",
        invalidTailwindDirective = "error",
        recommendedVariantOrder = "warning",
      },
      classAttributes = {
        "class",
        "className",
        "class:list",
        "classList",
        "ngClass",
      },
      includeLanguages = {
        eelixir = "html-eex",
        eruby = "erb",
        templ = "html",
        htmlangular = "html",
      },
    },
  },
  on_new_config = function(new_config)
    new_config.settings = new_config.settings or {}
    new_config.settings.editor = new_config.settings.editor or {}
    if not new_config.settings.editor.tabSize then
      new_config.settings.editor.tabSize = vim.lsp.util.get_effective_tabstop()
    end
  end,
  root_dir = function(fname)
    local root_files = {
      "tailwind.config.js",
      "tailwind.config.cjs",
      "tailwind.config.mjs",
      "tailwind.config.ts",
      "postcss.config.js",
      "postcss.config.cjs",
      "postcss.config.mjs",
      "postcss.config.ts",
    }
    return util.root_pattern(unpack(util.insert_package_json(root_files, "tailwindcss", fname)))(fname)
  end,
  docs = {
    description = [[
      https://github.com/tailwindlabs/tailwindcss-intellisense

      Tailwind CSS Language Server can be installed via npm:
      ```sh
      npm install -g @tailwindcss/language-server
    ]],
  },
}
