local M = {}

function M.on_attach(_, bufnr)
  local function bufmap(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
  end

  bufmap("n", "<leader>gg", "<cmd>Lspsaga lsp_finder<CR>", " LSP finder")
  bufmap("n", "<leader>gD", "<cmd>vim.lsp.buf.declaration<CR>", " Go to declaration")
  bufmap("n", "<leader>gd", "<cmd>Lspsaga peek_type_definition<CR>", "󰆧 Go to definition")
  bufmap("n", "<leader>gi", "<cmd>vim.lsp.buf.implementation<CR>", "󰡱 Go to implementation")
  bufmap("n", "<leader>ca", "<cmd>Lspsaga code_action<CR>", " Code action ")
  bufmap("n", "<leader>rn", "<cmd>Lspsaga rename<CR>", "󰟵 Rename")
  bufmap("n", "<leader>w", "<cmd>Lspsaga show_line_diagnostics<CR>", " Line diagnostics")
  bufmap("n", "<leader>D", "<cmd>Lspsaga show_cursor_diagnostics()<CR>", " Cursor diagnostics")
  bufmap("n", "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", " Jump previous diagnostics")
  bufmap("n", "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", " Jump next diagnostics")
  bufmap("n", "<leader>o", "<cmd>lua vim.lsp.buf.signature_help()<CR>", "󰔢 LSP signature")
  bufmap("n", "K", "<cmd>Lspsaga hover_doc<CR>", " Show documentation")
end

function M.capabilities()
  local ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
  local base = vim.lsp.protocol.make_client_capabilities()
  if ok and cmp_nvim_lsp.default_capabilities then
    local caps = cmp_nvim_lsp.default_capabilities(base)
    return caps
  else
    return base
  end
end

return M
