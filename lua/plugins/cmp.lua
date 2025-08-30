local cfg = require("config").options

return {
  "hrsh7th/nvim-cmp",
  lazy = false,
  dependencies = {
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-nvim-lsp",
    "neovim/nvim-lspconfig",
    "onsails/lspkind-nvim",
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
    "rafamadriz/friendly-snippets",
  },
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")
    local lspkind = require("lspkind")

    cmp.setup({
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      sources = {
        { name = "nvim_lsp" },
        { name = "path", priority = 20 },
        { name = "luasnip", priority = 10, keyword_length = 1 },
        { name = "buffer", option = { keyword_pattern = [[\k\+]] }, keyword_length = 1 },
        { name = "codeium" },
      },
      enabled = function()
        local buftype = vim.bo.buftype
        if buftype == "prompt" or vim.bo.filetype == "TelescopePrompt" then
          return false
        end
        local context = require("cmp.config.context")
        return not (context.in_treesitter_capture("comment") or context.in_syntax_group("Comment"))
      end,
      experimental = {
        ghost_text = true,
      },
      completion = {
        border = "rounded",
        scrollbar = "║",
        keyword_pattern = [[\k\+]],
      },
      mapping = {
        [cfg.keymaps.cmp.confirm_selection] = cmp.mapping.confirm({
          behavior = cmp.ConfirmBehavior.Replace,
          select = true,
        }),
        [cfg.keymaps.cmp.snipet_next] = cmp.mapping(function(fallback)
          if luasnip.expand_or_locally_jumpable() then
            luasnip.expand_or_jump()
          else
            fallback()
          end
        end, { "i", "s" }),
        [cfg.keymaps.cmp.snipet_previous] = cmp.mapping(function(fallback)
          if luasnip.jumpable(-1) then
            luasnip.jump(-1)
          else
            fallback()
          end
        end, { "i", "s" }),
        [cfg.keymaps.cmp.open_autocomplete] = cmp.mapping.complete(),
        [cfg.keymaps.cmp.next] = cmp.mapping(function(fallback)
          if luasnip.choice_active() then
            luasnip.change_choice(1)
          elseif cmp.visible() then
            cmp.select_next_item()
          else
            fallback()
          end
        end, { "i", "s" }),
        [cfg.keymaps.cmp.previous] = cmp.mapping(function(fallback)
          if luasnip.choice_active() then
            luasnip.change_choice(-1)
          elseif cmp.visible() then
            cmp.select_prev_item()
          else
            fallback()
          end
        end, { "i", "s" }),
      },
      sorting = {
        comparators = {
          function(...)
            return require("cmp_buffer"):compare_locality(...)
          end,
        },
      },
      formatting = {
        fields = { "abbr", "kind", "menu" },
        format = lspkind.cmp_format({
          mode = "symbol_text",
          preset = "codicons",
          symbol_map = {
            Codeium = "",
          },
        }),
      },
    })
  end,
}
