vim.opt.foldcolumn = "1"
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldenable = true
vim.opt.foldtext = ""
--vim.opt.statuscolumn = [[%!v:lua.require'snacks.statuscolumn'.get()]]
