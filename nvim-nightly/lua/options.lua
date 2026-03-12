-- Set leader key to space
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Set the end of buffer to nothing
vim.opt.fillchars = {
    eob = " ",
    -- diff = "╱",
    foldopen = "",
    foldclose = "",
    fold = " ",
    foldsep = " ",
}
-- Set to use the nerd font
vim.g.have_nerd_font = true

-- Make line numbers default
vim.opt.number = true

-- Relative line numbers
vim.opt.relativenumber = true

-- Don't show the mode as status line will do this
vim.opt.showmode = false

-- Sync the clipboard between OS and nvim
vim.schedule(function()
    vim.opt.clipboard = "unnamedplus"
end)

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Set how neovim will display certain whitespace characters in the editor
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type!
vim.opt.inccommand = "split"

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

-- Raise dialog box for saving current files
vim.opt.confirm = true

-- The indent with set to 4 tabs rather than 8
vim.opt.shiftwidth = 4

-- Tab stop
vim.opt.tabstop = 4

-- Disable swap file
vim.opt.swapfile = false

vim.opt.smartindent = true

vim.opt.laststatus = 0

vim.opt.termguicolors = true

vim.opt.smoothscroll = true

vim.opt.grepprg = "rg --vimgrep"

vim.opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" }

vim.opt.virtualedit = "block"

vim.opt.spell = true
vim.opt.spelllang = "en_us"
vim.opt.complete:append("kspell")
