local config = require("config").options

return {
  {
    "williamboman/mason.nvim",
    version = "1.11.0",
    cmd = "Mason",
    keys = {
      { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" },
    },
    build = ":MasonUpdate",
    opts = {
      ensure_installed = {},
    },
    config = function(_, opts)
      local tools = vim.iter(opts.ensure_installed):totable()

      if config.formatters then
        for _, ft_list in pairs(config.formatters) do
          for _, f in ipairs(ft_list) do
            table.insert(tools, f)
          end
        end
      end

      if config.linters then
        for _, ft_list in pairs(config.linters) do
          for _, l in ipairs(ft_list) do
            table.insert(tools, l)
          end
        end
      end

      table.sort(tools)
      local deduped = {}
      local last
      for _, name in ipairs(tools) do
        if name ~= last then
          table.insert(deduped, name)
          last = name
        end
      end

      require("mason").setup({
        ensure_installed = deduped,
      })

      local registry = require("mason-registry")
      registry:on("package:install:success", function()
        vim.defer_fn(function()
          require("lazy.core.handler.event").trigger({
            event = "FileType",
            buf = vim.api.nvim_get_current_buf(),
          })
        end, 100)
      end)
      registry.refresh(function()
        for _, pkg in ipairs(deduped) do
          local p = registry.get_package(pkg)
          if not p:is_installed() then
            p:install()
          end
        end
      end)
    end,
  },
}
