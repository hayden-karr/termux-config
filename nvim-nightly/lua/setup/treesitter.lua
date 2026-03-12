vim.pack.add({ { src = "https://github.com/nvim-treesitter/nvim-treesitter" } })

-- ============================================================================
-- TREESITTER LANGUAGE CONFIGURATION
-- ============================================================================

local languages = {
	"lua",
	"python",
	"rust",
	"typst",
	"toml",
	"vim",
	"vimdoc",
}

-- ============================================================================
-- TREESITTER SETUP
-- ============================================================================

require("nvim-treesitter.configs").setup({
	-- Install languages
	ensure_installed = languages,
	auto_install = true,
	sync_install = false,

	highlight = {
		enable = true,
		additional_vim_regex_highlighting = false,
	},

	indent = {
		enable = true,
	},

	-- Smart selection
	incremental_selection = {
		enable = true,
		keymaps = {
			init_selection = "<CR>",
			node_incremental = "<CR>",
			node_decremental = "<BS>",
			scope_incremental = "<TAB>",
		},
	},
})
