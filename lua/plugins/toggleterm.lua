---@diagnostic disable: param-type-mismatch
local comment = require("utils.comment")
local cfg = require("config").options

return {
  "akinsho/toggleterm.nvim",
  version = "*",
  event = "VeryLazy",
  opts = {
    size = 8,
    open_mapping = [[<c-\>]],
    hide_numbers = true,
    shade_filetypes = { "none", "fzf" },
    shade_terminals = true,
    shading_factor = "1",
    start_in_insert = false,
    insert_mappings = true,
    terminal_mappings = true,
    persist_size = false,
    close_on_exit = true,
    direction = "horizontal",
    shell = vim.o.shell,
    float_opts = {
      border = "single",
      col = 3,
      winblend = 3,
      title_pos = "left",
    },
    winbar = {
      enabled = false,
      name_formatter = function(term)
        return term.name
      end,
    },
  },
  config = function(_, opts)
    require("toggleterm").setup(opts)

    function _G.set_terminal_keymaps()
      local option = { buffer = true }
      vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], option)
      vim.keymap.set("t", "jk", [[<C-\><C-n>]], option)
      vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], option)
      vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], option)
      vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], option)
      vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], option)
      vim.keymap.set("t", "<C-w>", [[<C-\><C-n><C-w>]], option)
    end

    vim.cmd("autocmd! TermOpen term://*toggleterm#* lua set_terminal_keymaps()")

    local Terminal = require("toggleterm.terminal").Terminal

    local term1 = Terminal:new({ count = 1, direction = "horizontal" })
    local term2 = Terminal:new({ count = 2, direction = "horizontal" })

    function _G.toggle_term1()
      term1:toggle()
    end

    function _G.toggle_term2()
      term2:toggle()
    end

    function _G.toggle_term_both()
      if term1:is_open() or term2:is_open() then
        term1:close()
        term2:close()
      else
        term1:open(1)
        vim.cmd("wincmd h")
        term2:open(2)
      end
    end

    vim.keymap.set("n", cfg.keymaps.leader .. "1", function()
      _G.toggle_term1()
    end, comment(" Toggle terminal 1"))
    vim.keymap.set("n", cfg.keymaps.leader .. "2", function()
      _G.toggle_term2()
    end, comment(" Toggle terminal 2"))
    vim.keymap.set("n", cfg.keymaps.leader .. "3", function()
      _G.toggle_term_both()
    end, comment(" Toggle both terminals"))
  end,
}
