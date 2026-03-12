vim.pack.add({ { src = "https://github.com/echasnovski/mini.nvim" } })

require("mini.pairs").setup()
require("mini.surround").setup({
	silent = true,
})
require("mini.ai").setup()
require("mini.move").setup()
require("mini.splitjoin").setup()
require("mini.icons").setup()
require("mini.comment").setup()
