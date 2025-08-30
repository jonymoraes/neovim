return {
  "echasnovski/mini.hipatterns",
  event = "BufReadPre",
  opts = function()
    local hipatterns = require("mini.hipatterns")
    local utils = require("utils.color_utils")

    return {
      highlighters = {
        -- hex color directo, como #ff0000
        hex_color = hipatterns.gen_highlighter.hex_color({ priority = 2000 }),

        -- hsl como hsl(120, 50%, 50%)
        hsl_color = {
          pattern = "hsl%(%d+,%s?%d+%%,%s?%d+%%%)",
          group = function(_, match)
            local h, s, l = match:match("hsl%((%d+),%s?(%d+)%%,%s?(%d+)%%%)")
            h, s, l = tonumber(h), tonumber(s), tonumber(l)
            local hex = utils.hslToHex(h, s, l)
            return hipatterns.compute_hex_color_group(hex, "bg")
          end,
          priority = 2000,
        },
      },
    }
  end,
}
