local cfg = require("config").options
local comment = require("utils.comment")

return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-telescope/telescope-file-browser.nvim",
  },
  config = function()
    pcall(require("telescope").load_extension, "fzf")
    pcall(require("telescope").load_extension, "ui-select")

    local fb_actions = require("telescope").extensions.file_browser.actions
    local actions = require("telescope.actions")
    local telescope = require("telescope")
    local transform_mod = require("telescope.actions.mt").transform_mod
    local trouble = require("trouble")
    local trouble_telescope = require("trouble.sources.telescope")

    local nav = cfg.keymaps.telescope.navigation
    local fb = cfg.keymaps.telescope.file_browser
    local km = cfg.keymaps.telescope

    -- or create your custom action
    local custom_actions = transform_mod({
      open_trouble_qflist = function(_)
        trouble.toggle("quickfix")
      end,
    })

    require("telescope").setup({
      defaults = {
        path_display = { "smart" },
        mappings = {
          n = {
            [nav.close] = actions.close,
          },
          i = {
            [nav.previous] = actions.move_selection_previous,
            [nav.next] = actions.move_selection_next,
            [nav.quickfix_list] = actions.send_selected_to_qflist + custom_actions.open_trouble_qflist,
            [nav.trouble] = trouble_telescope.open,
          },
        },
      },
      extensions = {
        file_browser = {
          theme = "dropdown",
          hijack_netrw = true,
          ["ui-select"] = {
            require("telescope.themes").get_dropdown(),
          },
          mappings = {
            ["i"] = {
              [fb.delete_word] = function()
                vim.cmd("normal vbd")
              end,
            },
            n = {
              [fb.create] = fb_actions.create,
              [fb.goto_parent_dir] = fb_actions.goto_parent_dir,
              [fb.insert_mode] = function()
                vim.cmd("startinsert")
              end,
            },
          },
        },
      },
    })
    telescope.load_extension("fzf")

    vim.keymap.set("n", km.find_files, "<cmd>Telescope find_files<cr>", comment("󰱼 Fuzzy find files in cwd"))
    vim.keymap.set("n", km.recent_files, "<cmd>Telescope oldfiles<cr>", comment("󱋡 Fuzzy find recent files"))
    vim.keymap.set("n", km.live_grep, "<cmd>Telescope live_grep<cr>", comment("󱎸 Find string in cwd"))
    vim.keymap.set(
      "n",
      km.grep_string,
      "<cmd>Telescope grep_string<cr>",
      comment("󰈪 Find string under cursor in cwd")
    )
    vim.keymap.set("n", km.find_todos, "<cmd>TodoTelescope<cr>", comment(" Find TODOs"))
  end,
}
