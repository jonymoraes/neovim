-- Sync with system clipboard
vim.opt.clipboard = vim.env.SSH_TTY and "" or "unnamedplus"

-- Use spaces instead of tabs
vim.opt.cursorline = true

-- Use spaces instead of tabs
vim.opt.expandtab = true

-- Enable mouse mode
vim.opt.mouse = "a"

-- Print line number
vim.opt.number = true

-- Relative line numbers
vim.opt.relativenumber = true

-- Round indent
vim.opt.shiftround = true

-- Size of an indent
vim.opt.shiftwidth = 2

-- Number of spaces tabs count for
vim.opt.tabstop = 2

-- True color support
vim.opt.termguicolors = true

-- Don't ignore case with capitals
vim.opt.smartcase = true

-- Activate swap
vim.opt.swapfile = true

-- Do not create backup on save
vim.opt.backup = false

-- Do not keep .swp file on save
vim.opt.writebackup = false

-- Persistent undo
vim.opt.undofile = true

-- Set directory for storing undo history
vim.opt.undodir = vim.fn.stdpath("state") .. "/undo"

-- Set amount of undoes
vim.opt.undolevels = 1000

-- Save on BufLeave, focus lost
vim.opt.autowrite = true

-- Faster CursorHold events
vim.opt.updatetime = 300

-- Enable autoformatting
vim.g.autoformat = true

-- Configure completion menu behavior
vim.opt.completeopt = "menu,menuone,noselect"

-- Wrap lines at word boundaries instead of breaking mid-word
vim.opt.linebreak = true

-- Enable spell checking globally
vim.opt.spell = true

-- Set spell languages: English (US) and Spanish
vim.opt.spelllang = { "en_us", "es" }

-- Re-enable netrw plugins (required for downloading spell files)
vim.g.loaded_netrw = nil
vim.g.loaded_netrwPlugin = nil

-- Set to `false` to globally disable all snacks animations
vim.g.snacks_animate = true

-- Set root dir detection
-- Each entry can be:
-- * the name of a detector function like `lsp` or `cwd`
-- * a pattern or array of patterns like `.git` or `lua`.
-- * a function with signature `function(buf) -> string|string[]`
vim.g.root_spec = { "lsp", { ".git", "lua" }, "cwd" }

-- Hide deprecation warnings
vim.g.deprecation_warnings = false

-- Show the current document symbols location from Trouble in lualine
-- You can disable this for a buffer by setting `vim.b.trouble_lualine = false`
vim.g.trouble_lualine = true

-- Show some invisible characters
vim.opt.list = true

-- popup blend
vim.opt.pumblend = 10

-- Maximum number of entries in a popup
vim.opt.pumheight = 10

-- Dont show mode since we have a statusline
vim.opt.showmode = false

-- Columns of context
vim.opt.sidescrolloff = 8

-- Always show the signcolumn, otherwise it would shift the text each time
vim.opt.signcolumn = "yes"

-- Insert indents automatically
vim.opt.smartindent = true

-- Lower than default (1000) to quickly trigger which-key
vim.opt.timeoutlen = vim.g.vscode and 1000 or 300

-- Allow cursor to move where there is no text in visual block mode
vim.opt.virtualedit = "block"

-- Command-line completion mode
vim.opt.wildmode = "longest:full,full"

-- Minimum window width
vim.opt.winminwidth = 5

-- Fix markdown indentation settings
vim.g.markdown_recommended_style = 0

-- Put new windows below current
vim.opt.splitbelow = true

-- Keep current split mode
vim.opt.splitkeep = "screen"

-- Put new windows right of current
vim.opt.splitright = true

-- Remove bottom gap on lualine
vim.opt.winbar = nil

