return {
  "catgoose/nvim-colorizer.lua",
  event = "VeryLazy",
  config = function()
    require("colorizer").setup({
      filetypes = {
        "*",
      },
      user_default_options = {
        RGB = true,
        RRGGBB = true,
        names = true,
        css = true,
        css_fn = true,
        tailwind = true,
        -- mode = "background", -- Set the display mode.
        sass = { enable = true, parsers = { "" } },
      },
      buftypes = {},
    })
  end,
}
