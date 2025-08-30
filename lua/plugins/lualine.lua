return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  requires = {
    "nvim-tree/nvim-web-devicons",
    opt = true,
  },
  config = function()
    vim.o.laststatus = vim.g.lualine_laststatus or 3

    local function dap_status()
      local ok, dap = pcall(require, "dap")
      if ok and dap.status() ~= "" then
        return "  " .. dap.status()
      end
      return ""
    end

    local function gitsigns_diff_source()
      local gitsigns = vim.b.gitsigns_status_dict
      if gitsigns then
        return {
          added = gitsigns.added,
          modified = gitsigns.changed,
          removed = gitsigns.removed,
        }
      end
    end

    require("lualine").setup({
      options = {
        theme = "kanagawa",
        icons_enabled = true,
        globalstatus = true,
        disabled_filetypes = {
          statusline = { "dashboard", "alpha", "starter" },
        },
      },
      sections = {
        lualine_a = {
          {
            "mode",
            icon = "",
          },
        },
        lualine_b = { "branch" },
        lualine_c = {
          { "filename", path = 1 },
          {
            "diagnostics",
            symbols = {
              error = " ",
              warn = " ",
              info = " ",
              hint = "󰌶 ",
            },
          },
        },
        lualine_x = {
          dap_status,
          {
            "diff",
            symbols = { added = " ", modified = " ", removed = " " },
            source = gitsigns_diff_source,
          },
          "filetype",
        },
        lualine_y = {
          { "progress", separator = " ", padding = { left = 1, right = 0 } },
          { "location", padding = { left = 0, right = 1 } },
        },
        lualine_z = {
          function()
            return " " .. os.date("%R")
          end,
        },
      },
      extensions = { "neo-tree", "lazy", "fzf" },
    })
  end,
}
