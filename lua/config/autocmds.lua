-- Periodic GC on CursorHold to prevent memory buildup
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    if collectgarbage then
      collectgarbage("collect")
    end
  end,
})

-- Periodically clear unused buffers and run garbage collection
vim.api.nvim_create_autocmd("FocusGained", {
  callback = function()
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
      local ok = pcall(vim.api.nvim_buf_get_option_value, bufnr, "modifiable", {})
      if ok then
        local ft = vim.api.nvim_buf_get_option_value(bufnr, "filetype", {})
        local is_visible = vim.fn.bufwinnr(bufnr) ~= -1
        if
          ok
          and not vim.api.nvim_buf_get_option_value(bufnr, "modified", {})
          and not vim.api.nvim_buf_get_option_value(bufnr, "modifiable", {})
        then
          if is_visible and ft ~= "neo-tree" then
            vim.api.nvim_buf_delete(bufnr, { force = true })
          end
        end
      end
    end
    collectgarbage("collect")
  end,
})

-- Auto-save on focus loss or idle
vim.api.nvim_create_autocmd({ "InsertLeave", "FocusLost" }, {
  callback = function()
    vim.cmd("silent! write")
  end,
})

-- Highlight on yank to give visual feedback
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank({ timeout = 200 })
  end,
})

vim.diagnostic.config({
  virtual_text = {
    spacing = 4,
    prefix = "●",
    source = true,
    format = nil,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.HINT] = "󰌶 ",
      [vim.diagnostic.severity.INFO] = " ",
    },
  },
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    source = "if_many",
  },
})

-- Remove trailing whitespace on save
vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function()
    vim.cmd([[%s/\s\+$//e]])
  end,
})

-- Set relative number only in normal mode
vim.api.nvim_create_autocmd({ "InsertEnter", "InsertLeave" }, {
  callback = function()
    if vim.wo.relativenumber then
      vim.wo.relativenumber = vim.fn.mode() ~= "i"
    end
  end,
})

-- Resize splits evenly when window is resized
vim.api.nvim_create_autocmd("VimResized", {
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})

-- Trigger download when a spell file is missing
vim.api.nvim_create_autocmd("SpellFileMissing", {
  callback = function(event)
    vim.fn.Download_spell_file(event.match)
  end,
})

-- Check if we need to reload the file when it changed
vim.api.nvim_create_autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = vim.api.nvim_create_augroup("checktime", { clear = true }),
  callback = function()
    if vim.o.buftype ~= "nofile" then
      vim.cmd("checktime")
    end
  end,
})

-- close some filetypes with <q>
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("close_with_q", { clear = true }),
  pattern = {
    "PlenaryTestPopup",
    "grug-far",
    "help",
    "lspinfo",
    "notify",
    "qf",
    "spectre_panel",
    "startuptime",
    "tsplayground",
    "neotest-output",
    "checkhealth",
    "neotest-summary",
    "neotest-output-panel",
    "dbout",
    "gitsigns-blame",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", {
      buffer = event.buf,
      silent = true,
      desc = "Quit buffer",
    })
  end,
})

-- Handlebars highlighting
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.hbs",
  callback = function()
    vim.bo.filetype = "html"
  end,
})

-- Angular html types
vim.filetype.add({
  pattern = {
    ["*.component.html"] = "htmlangular",
  },
})
