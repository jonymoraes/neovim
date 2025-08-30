-- config
local config = {
  ui = {
    theme = "kanagawa",
    border = "rounded",
  },
  keymaps = {
    leader = "\\",
    telescope = {
      find_files = "<leader>ff",
      recent_files = "<leader>fr",
      live_grep = "<leader>fl",
      grep_string = "<leader>fs",
      find_todos = "<leader>ft",
      navigation = {
        close = "q",
        previous = "<C-k>",
        next = "<C-j>",
        quickfix_list = "<C-q>",
        trouble = "<C-t>",
      },
      file_browser = {
        create = "N",
        goto_parent_dir = "h",
        insert_mode = "/",
        delete_word = "<C-w>",
      },
    },
    cmp = {
      confirm_selection = "<C-l>",
      snipet_next = "<Tab>",
      snipet_previous = "<S-Tab>",
      open_autocomplete = "<C-Space>",
      previous = "<C-k>",
      next = "<C-j>",
    },
    conform = {
      format_embedded = "<leader>fe",
      format_all = "<leader>fa",
    },
    git = {},
  },
  formatters = {
    javascript = { "eslint_d", "prettier" },
    typescript = { "eslint_d", "prettier" },
    javascriptreact = { "eslint_d", "prettier" },
    typescriptreact = { "eslint_d", "prettier" },
    svelte = { "eslint_d", "prettier" },
    css = { "prettier" },
    html = { "prettier" },
    htmlangular = { "prettier" },
    json = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier" },
    graphql = { "prettier" },
    liquid = { "prettier" },
    lua = { "stylua" },
    python = { "isort", "black" },
  },
  linters = {
    javascript = { "eslint_d" },
    typescript = { "eslint_d" },
    javascriptreact = { "eslint_d" },
    typescriptreact = { "eslint_d" },
    python = { "flake8" },
    lua = { "luacheck" },
  },
}

-- setup
require("config").setup(config)

-- load config
require("config.keymaps")
require("config.autocmds")
require("config.options")

-- lazy.vim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
---@diagnostic disable-next-line: undefined-field
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- lazy.nvim setup
require("lazy").setup({
  { import = "plugins" },
}, {
  install = {
    colorscheme = { "kanagawa", "tokyonight", "habamax", "catppuccin" },
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
