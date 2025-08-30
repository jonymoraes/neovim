return {
  "lukas-reineke/indent-blankline.nvim",
  event = "BufRead",
  opts = function()
    vim.api.nvim_set_keymap("n", "<leader>ug", "<cmd>IndentBlanklineToggle<CR>", { noremap = true, silent = true })

    return {
      indent = {
        char = "│",
        tab_char = "│",
      },
      scope = {
        show_start = true,
        show_end = false,
      },
      exclude = {
        filetypes = {
          "help",
          "alpha",
          "dashboard",
          "neo-tree",
          "Trouble",
          "trouble",
          "lazy",
          "mason",
          "notify",
          "toggleterm",
          "lazyterm",
        },
      },
    }
  end,
  main = "ibl",
}
