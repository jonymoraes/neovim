return {
  "folke/noice.nvim",
  dependencies = {
    "MunifTanjim/nui.nvim",
    "rcarriga/nvim-notify",
  },
  event = "VeryLazy",
  opts = {
    lsp = {
      override = {
        ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
        ["vim.lsp.util.stylize_markdown"] = true,
        ["cmp.entry.get_documentation"] = true,
      },
    },
    routes = {
      {
        filter = {
          event = "msg_show",
          any = {
            { find = "%d+L, %d+B" },
            { find = "; after #%d+" },
            { find = "; before #%d+" },
          },
        },
        view = "mini",
      },
    },
    presets = {
      bottom_search = true,
      command_palette = true,
      long_message_to_split = true,
    },
  },
  keys = {
    { "<leader>sn", "", desc = "+noice" },
    {
      "<S-Enter>",
      function() require("noice").redirect(vim.fn.getcmdline()) end,
      mode = "c",
      desc = "Redirect Cmdline"
    },
    {
      "<leader>snl",
      function() require("noice").cmd("last") end,
      desc = "Noice Last Message"
    },
    {
      "<leader>snh",
      function() require("noice").cmd("history") end,
      desc = "Noice History"
    },
    {
      "<leader>sna",
      function() require("noice").cmd("all") end,
      desc = "Noice All"
    },
    {
      "<leader>snd",
      function() require("noice").cmd("dismiss") end,
      desc = "Dismiss All"
    },
    {
      "<leader>snt",
      function() require("noice").cmd("pick") end,
      desc = "Noice Picker"
    },
    {
      "<C-f>",
      function()
        if not require("noice.lsp").scroll(4) then return "<C-f>" end
      end,
      mode = { "i", "n", "s" },
      silent = true,
      expr = true,
      desc = "Scroll Forward"
    },
  },
  config = function(_, opts)
    if vim.o.filetype == "lazy" then
      vim.cmd([[messages clear]])
    end
    require("noice").setup(opts)

    -- Set transparency for Noice popups
    vim.cmd([[
      hi! link NoiceCmdlinePopup NormalFloat
      hi! link NoicePopup NormalFloat
      hi! link NoicePopupmenu NormalFloat
      hi! link NoiceMini NormalFloat
      hi! link NoiceConfirm NormalFloat
    ]])
  end,
}
