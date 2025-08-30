local config = require("config").options

return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufWritePost", "InsertLeave", "TextChanged" },
    opts = {
      linters_by_ft = config.linters or {},
      events = { "BufReadPost", "BufWritePost", "InsertLeave", "TextChanged" },
    },
    config = function(_, opts)
      local lint = require("lint")

      lint.linters_by_ft = opts.linters_by_ft

      local function debounce(fn, ms)
        local timer_id = nil
        return function(...)
          local args = { ... }
          if timer_id then
            vim.fn.timer_stop(timer_id)
          end
          timer_id = vim.fn.timer_start(ms, function()
            fn(unpack(args))
          end)
        end
      end

      local function find_eslint_root(start_dir)
        local config_files = {
          "eslint.config.mjs",
          ".eslintrc",
          ".eslintrc.js",
          ".eslintrc.cjs",
          ".eslintrc.json",
          "package.json",
        }
        local found = vim.fs.find(config_files, {
          path = start_dir,
          upward = true,
          limit = 1,
        })[1]

        if not found then
          return nil
        end

        -- For package.json, check if eslint config exists inside
        if found:match("package%.json$") then
          local ok, content = pcall(vim.fn.readfile, found)
          if not ok then
            return nil
          end
          local json = vim.fn.json_decode(table.concat(content, "\n"))
          if json and (json.eslintConfig or (json.scripts and json.scripts.lint)) then
            return vim.fs.dirname(found)
          else
            return nil
          end
        end

        return vim.fs.dirname(found)
      end

      -- Get root dir for linting
      local function get_cwd()
        local bufnr = vim.api.nvim_get_current_buf()
        local file_dir = vim.fn.expand("%:p:h")
        local root = find_eslint_root(file_dir)
        if root then
          return root
        end

        -- fallback: try to get LSP root_dir
        local clients = vim.lsp.get_clients({ bufnr = bufnr })
        for _, client in ipairs(clients) do
          if client.root_dir and vim.startswith(file_dir, client.root_dir) then
            return client.root_dir
          end
        end

        return file_dir
      end

      -- Main lint function
      local function on_lint()
        local ft = vim.bo.filetype
        local filename = vim.api.nvim_buf_get_name(0)

        -- 🛑 Skip linting .mjs files
        if filename:match("%.mjs$") then
          return
        end

        if filename:match("ecosystem%.config%.js$") then
          return
        end

        local names = lint._resolve_linter_by_ft(ft) or {}

        vim.list_extend(names, lint.linters_by_ft["_"] or {})
        vim.list_extend(names, lint.linters_by_ft["*"] or {})

        local valid = {}
        for _, name in ipairs(names) do
          if lint.linters[name] then
            table.insert(valid, name)
          else
            vim.notify("nvim-lint: linter not found: " .. name, vim.log.levels.WARN)
          end
        end

        if #valid == 0 then
          return
        end

        local cwd = get_cwd()
        -- Prevent eslint_d if no config exists
        if vim.tbl_contains(valid, "eslint_d") and not find_eslint_root(cwd) then
          return
        end

        lint.try_lint(valid, { cwd = cwd })
      end

      local group = vim.api.nvim_create_augroup("nvim-lint", { clear = true })
      vim.api.nvim_create_autocmd(opts.events or {}, {
        group = group,
        callback = debounce(on_lint, 150),
      })
    end,
  },
}
