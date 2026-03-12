vim.pack.add({ { src = "https://github.com/akinsho/toggleterm.nvim" } })

vim.opt.autochdir = true

local terminal_config = {
	direction = "float",
	float_opts = {
		border = "rounded",
		winblend = 5, -- semi-transparent (0-100, where higher = more transparent)
	},
}

require("toggleterm").setup(terminal_config)

-- Project-aware terminal that recreates itself when switching projects
local Terminal = require("toggleterm.terminal").Terminal
local project_terminal = nil
local last_cwd = nil

local function get_project_root()
	-- Try git root first else return the current working directory
	return vim.fs.root(0, ".git") or vim.fn.getcwd()
end

local function smart_terminal_toggle()
	local current_root = get_project_root()

	-- If project changed, close old terminal and create new one
	if last_cwd ~= current_root then
		if project_terminal then
			project_terminal:close()
		end

		project_terminal = Terminal:new(vim.tbl_extend("force", terminal_config, { dir = current_root }))

		last_cwd = current_root
	end

	project_terminal:toggle()
end

-- make it globally accesible
_G.smart_terminal_toggle = smart_terminal_toggle
