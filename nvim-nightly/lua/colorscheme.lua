-- vim.cmd("colorscheme desert")

vim.pack.add({ { src = "https://github.com/ellisonleao/gruvbox.nvim" } })

require("gruvbox").setup({
	terminal_colors = true,
	undercurl = true,
	underline = true,
	bold = true,
	italic = {
		strings = false,
		emphasis = false,
		comments = false,
		operators = false,
		folds = false,
	},
	strikethrough = true,
	invert_selection = false,
	invert_signs = false,
	invert_tabline = false,
	invert_intend_guides = false,
	inverse = true,
	contrast = "hard", -- can be "hard", "soft" or empty string
	palette_overrides = {},
	overrides = {
		-- Make SignColumn transparent for gitsigns
		SignColumn = { bg = "NONE" },

		-- Remove background from LSP diagnostic signs while keeping their colors
		DiagnosticSignError = { fg = "#FF2962", bg = "NONE" },
		DiagnosticSignWarn = { fg = "#fabd2f", bg = "NONE" },
		DiagnosticSignInfo = { fg = "#83a598", bg = "NONE" },
		DiagnosticSignHint = { fg = "#8ec07c", bg = "NONE" },
		DiagnosticSignOk = { fg = "#b8bb26", bg = "NONE" },
		FoldColumn = { bg = "NONE" },
		Folded = { bg = "NONE" },
		CursorLineFold = { link = "CursorLine" },
	},
	dim_inactive = false,
	transparent_mode = false,
})

vim.pack.add({ { src = "https://github.com/catppuccin/nvim", name = "catppuccin" } })

vim.cmd.colorscheme("gruvbox")
