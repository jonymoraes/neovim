local config = require("config").options
local comment = require("utils.comment")

vim.g.mapleader = config.keymaps.leader

-- Indentation
vim.keymap.set("v", "<", "<gv", comment(" Indent backward"))
vim.keymap.set("v", ">", ">gv", comment(" Indent forward"))

vim.keymap.set("n", "<C-a>", "ggVG", comment(" Select all"))
vim.keymap.set("n", "n", "nzzzv", comment(" Next"))
vim.keymap.set("n", "N", "Nzzzv", comment(" Previous"))

-- https://github.com/mhinz/vim-galore#saner-behavior-of-n-and-n
vim.keymap.set("n", "n", "'Nn'[v:searchforward].'zv'", { expr = true, desc = "Next Search Result" })
vim.keymap.set("x", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
vim.keymap.set("o", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
vim.keymap.set("n", "N", "'nN'[v:searchforward].'zv'", { expr = true, desc = "Prev Search Result" })
vim.keymap.set("x", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })
vim.keymap.set("o", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })

-- Text edit
vim.keymap.set("n", "y", '"+y', comment(" Copy to system clipboard"))
vim.keymap.set("n", "p", "p`[v`]=", comment(" Paste and auto-indent"))
vim.keymap.set("n", "<S-p>", '"+p', comment(" Paste from system clipboard"))

vim.keymap.set("n", "x", "x", comment("󰆐 Cut"))
vim.keymap.set("n", "u", "<CMD>u<CR>", comment("󰕌 Undo"))
vim.keymap.set("n", "<C-r>", "<CMD>redo<CR>", comment("󰑎 Redo"))

-- Scroll centering
vim.keymap.set("n", "<C-d>", "<C-d>zz", comment(" Scroll down and center"))
vim.keymap.set("n", "<C-u>", "<C-u>zz", comment(" Scroll up and center"))

-- Lazy
vim.keymap.set("n", "<leader>l", "<cmd>Lazy<cr>", comment("Lazy"))

-- Move Window
vim.keymap.set("n", "<Space>", "<C-w>w", comment("󰆾 Move"))
vim.keymap.set("n", "<C-h>", "<C-w>h", comment("󰜲 Navigate left"))
vim.keymap.set("n", "<C-l>", "<C-w>l", comment("󰜵 Navigate right"))
vim.keymap.set("n", "<C-k>", "<C-w>k", comment("󰜸 Navigate up"))
vim.keymap.set("n", "<C-j>", "<C-w>j", comment("󰜯 Navigate down"))

-- Move Lines
vim.keymap.set("n", "<A-j>", "<cmd>m .+1<cr>==", comment("Move Down"))
vim.keymap.set("n", "<A-k>", "<cmd>m .-2<cr>==", comment("Move Up"))
vim.keymap.set("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", comment("Move Down"))
vim.keymap.set("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", comment("Move Up"))
vim.keymap.set("v", "<A-j>", ":m '>+1<cr>gv=gv", comment("Move Down"))
vim.keymap.set("v", "<A-k>", ":m '<-2<cr>gv=gv", comment("Move Up"))

-- highlights under cursor
vim.keymap.set("n", "<leader>ui", vim.show_pos, comment("Inspect Pos"))
vim.keymap.set("n", "<leader>uI", "<cmd>InspectTree<cr>", comment("Inspect Tree"))

-- Escape alternative
vim.keymap.set({ "i", "n", "v" }, "<C-c>", [[<C-\><C-n>]], comment("󰜉 Escape insert/visual/normal"))

-- Delete all buffers except current
vim.keymap.set(
  "n",
  "<leader>bq",
  '<Esc>:%bdelete|edit #|normal`"<Return>',
  comment("󰆴 Close all buffers except current")
)

-- Disable mappings (Alt-j/k and visual block moves)
vim.api.nvim_set_keymap("x", "J", "<Nop>", comment(" Disabled"))
vim.api.nvim_set_keymap("x", "K", "<Nop>", comment(" Disabled"))
vim.api.nvim_set_keymap("x", "1", "<Nop>", comment(" Disabled"))
vim.api.nvim_set_keymap("x", "2", "<Nop>", comment(" Disabled"))
vim.keymap.set({ "v", "i" }, "<C-z>", "<CMD><CR>", comment(" Disabled"))

-- Save file
vim.api.nvim_set_keymap("n", "<C-s>", ":lua SaveFile()<CR>", comment(" Save current file"))

function SaveFile()
  if vim.fn.empty(vim.fn.expand("%:t")) == 1 then
    vim.notify("No file to save", vim.log.levels.WARN)
    return
  end

  local filename = vim.fn.expand("%:t")
  local success, err = pcall(function()
    vim.cmd("silent! write")
  end)

  if success then
    vim.notify(" " .. filename .. " saved")
  else
    vim.notify(" Error: " .. err, vim.log.levels.ERROR)
  end
end
