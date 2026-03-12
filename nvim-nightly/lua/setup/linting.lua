-- Install linting plugin
vim.pack.add({
	{ src = "https://github.com/mfussenegger/nvim-lint" },
})

-- ============================================================================
-- LINTING CONFIGURATION
-- ============================================================================

require("lint").linters_by_ft = {
	python = { "ruff" },
}

-- Auto-lint on text changes and buffer read (not on save since conform handles that)
vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "TextChanged", "InsertLeave" }, {
	callback = function()
		-- Debounce linting to avoid excessive calls
		vim.defer_fn(function()
			require("lint").try_lint()
		end, 100)
	end,
})
