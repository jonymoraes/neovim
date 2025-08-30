local lsp_utils = require("utils.lsp")
local util = require("lspconfig.util")

-- Save the original handler to call it later
local default_handler = vim.lsp.handlers["textDocument/publishDiagnostics"]

local function find_root(fname)
  local markers = {
    "tsconfig.json",
    "jsconfig.json",
    "nest-cli.json",
    "ormconfig.json",
    "angular.json",
    "next.config.js",
    "package.json",
    ".git",
  }
  return util.root_pattern(unpack(markers))(fname)
end

return {
  cmd = { "typescript-language-server", "--stdio" },
  init_options = {
    hostInfo = "neovim",
    preferences = {
      diagnosticMode = "workspace",
      diagnosticCodesToIgnore = { 80005, 7044, 80001 },
    },
  },
  filetypes = {
    "javascript",
    "javascriptreact",
    "javascript.jsx",
    "typescript",
    "typescriptreact",
    "typescript.tsx",
    "json",
    "jsonc",
  },
  root_dir = find_root,
  single_file_support = true,

  handlers = {
    ["_typescript.rename"] = function(_, result, ctx)
      local client = vim.lsp.get_client_by_id(ctx.client_id)
      if client and result and result.textDocument and result.textDocument.uri and result.position then
        vim.lsp.util.show_document({
          uri = result.textDocument.uri,
          range = { start = result.position, ["end"] = result.position },
        }, client.offset_encoding)
      end
      vim.lsp.buf.rename()
      return vim.NIL
    end,

    ["textDocument/publishDiagnostics"] = function(err, method, result, client_id)
      local client = vim.lsp.get_client_by_id(client_id)
      if client and client.name == "tsserver" and result and result.diagnostics then
        local seen = {}
        local filtered = {}
        for _, diag in ipairs(result.diagnostics) do
          local is_commonjs_warning =
            diag.message:match("File is a CommonJS module; it may be converted to an ES module")
          local key = diag.message .. "@" .. diag.range.start.line .. ":" .. diag.range.start.character

          -- Filter out code 80001 and the commonjs warning, also avoid duplicates
          if diag.code ~= 80001 and not is_commonjs_warning then
            if not seen[key] then
              table.insert(filtered, diag)
              seen[key] = true
            end
          end
        end
        result.diagnostics = filtered
      end
      return default_handler(err, method, result, client_id)
    end,
  },

  on_attach = function(client, bufnr)
    lsp_utils.on_attach(client, bufnr)

    vim.api.nvim_buf_create_user_command(bufnr, "LspTypescriptSourceAction", function()
      local kinds = client.server_capabilities.codeActionProvider
          and client.server_capabilities.codeActionProvider.codeActionKinds
        or {}
      local source = vim.tbl_filter(function(k)
        return vim.startswith(k, "source.")
      end, kinds)
      vim.lsp.buf.code_action({
        context = { only = source, diagnostics = vim.diagnostic.get(bufnr) },
      })
    end, { desc = "TypeScript: source-code actions" })
  end,
}
