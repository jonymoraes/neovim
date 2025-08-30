local cfg = require("config").options

local function should_format(bufnr)
  local ft = vim.bo[bufnr].filetype
  local filename = vim.api.nvim_buf_get_name(bufnr)

  local skip_filetypes = {
    snacks_dashboard = true,
    dashboard = true,
  }

  local is_material_file = filename:match("material%.scss$")
  local is_custom_file = filename:match("custom%.scss$")

  return not skip_filetypes[ft] and not is_material_file and not is_custom_file
end

return {
  "stevearc/conform.nvim",
  dependencies = { "mason.nvim" },
  lazy = true,
  cmd = "ConformInfo",
  event = { "BufReadPre", "BufNewFile" },

  keys = {
    {
      cfg.keymaps.conform.format_embedded,
      function()
        local bufnr = vim.api.nvim_get_current_buf()
        if not should_format(bufnr) then
          return
        end
        require("conform").format({
          formatters = { "injected" },
          timeout_ms = 3000,
        })
      end,
      mode = { "n", "v" },
      desc = "Format Injected Langs",
    },
    {
      cfg.keymaps.conform.format_all,
      function()
        local bufnr = vim.api.nvim_get_current_buf()
        if not should_format(bufnr) then
          return
        end
        require("conform").format({
          lsp_fallback = true,
          async = false,
          timeout_ms = 1000,
        })
      end,
      mode = { "n", "v" },
      desc = "Format file or selection",
    },
  },

  config = function()
    local conform = require("conform")
    conform.setup({
      formatters_by_ft = cfg.formatters or {},
      format_on_save = function(bufnr)
        if not should_format(bufnr) then
          return false
        end
        return {
          lsp_fallback = true,
          async = false,
          timeout_ms = 1000,
        }
      end,
    })
  end,
}
