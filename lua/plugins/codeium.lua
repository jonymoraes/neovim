return {
  "Exafunction/codeium.nvim",
  event = "BufEnter",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "hrsh7th/nvim-cmp",
  },
  config = function()
    require("codeium").setup({
      workspace_root = { use_lsp = true },
    })

    local _notify = vim.notify
    ---@diagnostic disable-next-line: duplicate-set-field
    vim.notify = function(msg, ...)
      if type(msg) == "string" and msg:match("completion request failed") then
        return
      end
      _notify(msg, ...)
    end
  end,
}
