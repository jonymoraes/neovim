local config = require("config").options

return {
  {
    "rebelot/kanagawa.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      require("kanagawa").setup({
        transparent = true,
        compile = false,
        undercurl = true,
        commentStyle = { italic = true },
        dimInactive = false,
        terminalColors = true,
        colors = {
          palette = {},
          theme = {
            wave = {
              ui = {
                float = {
                   bg = "none",
                },
              },
            },
            lotus = {},
            dragon = {
              syn = {
                parameter = "yellow",
              },
            },
            all = {
              ui = {
                bg_gutter = "none"
              }
            }
          },
        },
        theme = "wave",
        background = {
          dark = "wave",
          light = "lotus"
        },
        overrides = function()
          return {
            LineNr = { bg = "none" },
            NormalFloat = { bg = "none" },
            FloatBorder = { bg = "none" },
            FloatTitle = { bg = "none" },
            TelescopeNormal = { bg = "none" },
            TelescopeBorder = { bg = "none" },
            LspInfoBorder = { bg = "none" },
            NoiceCmdlinePopup = { bg = "none" },
            NoicePopup = { bg = "none" },
            NoicePopupmenu = { bg = "none" },
            NoiceMini = { bg = "none" },
            NoiceConfirm = { bg = "none" },
          }
        end,
      })
      -- Set colorscheme using the theme from config
      vim.cmd.colorscheme(config.ui.theme)
    end,
  },
  {
    "folke/tokyonight.nvim",
    priority = 900,
    lazy = true,
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = true,
    opts = { style = "moon" },
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        transparent_background = true,
        term_colors = false,
        show_end_of_buffer = true,
        integrations = {
          aerial = true,
          alpha = true,
          cmp = true,
          dashboard = true,
          flash = true,
          grug_far = true,
          gitsigns = true,
          headlines = true,
          illuminate = true,
          indent_blankline = { enabled = true },
          leap = true,
          lsp_trouble = true,
          mason = true,
          markdown = true,
          mini = true,
          native_lsp = {
            enabled = true,
            underlines = {
              errors = { "undercurl" },
              hints = { "undercurl" },
              warnings = { "undercurl" },
              information = { "undercurl" },
            },
          },
          navic = { enabled = true, custom_bg = "lualine" },
          neotest = true,
          neotree = true,
          noice = true,
          notify = true,
          semantic_tokens = true,
          telescope = true,
          treesitter = true,
          treesitter_context = true,
          which_key = true,
        },
      })
    end
  }
}
