local lsp_utils = require("utils.lsp")

local function set_python_path(path)
  local bufnr = vim.api.nvim_get_current_buf()
  local clients = vim.lsp.get_clients({ bufnr = bufnr })
  for _, client in ipairs(clients) do
    if client.name == "pyright" then
      local current_python = type(client.settings) == "table" and client.settings.python or nil
      if type(current_python) ~= "table" then
        current_python = {}
      end
      client.settings = client.settings or {}
      client.settings.python = vim.tbl_deep_extend("force", current_python, { pythonPath = path })

      local current_config = type(client.config) == "table" and client.config.settings or nil
      if type(current_config) ~= "table" then
        current_config = {}
      end
      client.config = client.config or {}
      client.config.settings = vim.tbl_deep_extend("force", current_config, { python = { pythonPath = path } })

      client:request("workspace/didChangeConfiguration", { settings = client.config.settings }, function(err, _)
        if err then
          vim.notify("Error updating Pyright config: " .. err.message, vim.log.levels.ERROR)
        else
          vim.notify("Pyright configuration updated", vim.log.levels.INFO)
        end
      end)
    end
  end
end

return {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = {
    "pyproject.toml",
    "setup.py",
    "setup.cfg",
    "requirements.txt",
    "Pipfile",
    "pyrightconfig.json",
    ".git",
  },
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "openFilesOnly",
      },
    },
  },
  on_attach = function(client, bufnr)
    lsp_utils.on_attach(client, bufnr)

    vim.api.nvim_buf_create_user_command(bufnr, "LspPyrightOrganizeImports", function()
      client:request("workspace/executeCommand", {
        command = "pyright.organizeimports",
        arguments = { vim.uri_from_bufnr(bufnr) },
      })
    end, { desc = "Organize Imports" })

    vim.api.nvim_buf_create_user_command(bufnr, "LspPyrightSetPythonPath", set_python_path, {
      desc = "Reconfigure pyright with the provided python path",
      nargs = 1,
      complete = "file",
    })
  end,
  capabilities = lsp_utils.capabilities(),
}
