vim.pack.add({ { src = "https://github.com/nvim-treesitter/nvim-treesitter" } })

-- ============================================================================
-- TREESITTER LANGUAGE CONFIGURATION
-- ============================================================================

local languages = {
	"lua",
	"python",
	"rust",
	"toml",
	"vim",
	"vimdoc",
}

-- ============================================================================
-- TREESITTER SETUP
-- ============================================================================

require("nvim-treesitter").setup({
	ensure_installed = languages,
	highlight = { enable = true },
	indent = { enable = true },
})
