vim.pack.add({ { src = "https://github.com/RRethy/vim-illuminate" } })

--local visual_hl = vim.api.nvim_get_hl(0, { name = "Visual" })
local visual_hl = "#3c3836"
--local highlighting = { bg = visual_hl.bg, blend = 0 } -- blend = transparency (0=opaque, 100=fully transparent)
local highlighting = { bg = visual_hl }

require("illuminate").configure({
    under_cursor = true,
    filetypes_denylist = {
        "snacks_dashboard",
        "dirbuf",
        "dirvish",
        "fugitive",
        "markdown",
    },
    vim.api.nvim_set_hl(0, "IlluminatedWordText", highlighting),
    vim.api.nvim_set_hl(0, "IlluminatedWordRead", highlighting),
    vim.api.nvim_set_hl(0, "IlluminatedWordWrite", highlighting),
})

--[[
	vim.api.nvim_set_hl(0, "IlluminatedWordText", { link = "Visual" }),

	vim.api.nvim_set_hl(0, "IlluminatedWordWrite", {
		link = "Visual",
		blend = 100,
	}),
--]]
