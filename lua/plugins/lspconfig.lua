local lsp_utils = require("utils.lsp")

return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    on_attach = lsp_utils.on_attach,
    capabilities = lsp_utils.capabilities(),
    handlers = {},
  },
  config = function(_, opts)
    local lspconfig = require("lspconfig")
    local servers_path = vim.fn.stdpath("config") .. "/lua/servers"

    -- reload capabilities in case Mason added new servers
    opts.capabilities = lsp_utils.capabilities()
    local default_on_attach = opts.on_attach
    local default_handlers = opts.handlers

    for _, file in ipairs(vim.split(vim.fn.globpath(servers_path, "*.lua"), "\n")) do
      local name = vim.fn.fnamemodify(file, ":t:r")
      local server_opts = require("servers." .. name) or {}

      -- merge on_attach
      local on_attach = default_on_attach
      if server_opts.on_attach then
        local specific = server_opts.on_attach
        on_attach = function(client, bufnr)
          default_on_attach(client, bufnr)
          specific(client, bufnr)
        end
      end
      -- merge handlers
      local handlers = vim.tbl_deep_extend("force", {}, default_handlers or {}, server_opts.handlers or {})

      -- final setup table
      local merged = vim.tbl_deep_extend("force", {}, opts, server_opts, {
        on_attach = on_attach,
        capabilities = opts.capabilities,
        handlers = handlers,
      })

      lspconfig[name].setup(merged)
    end
  end,
}
