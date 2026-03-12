local function load_setup()
	local setup_dir = vim.fn.stdpath("config") .. "/lua/setup"

	local setup_files = vim.fs.find(function(name, path)
		return name:match("%.lua$") and name ~= "init.lua"
	end, {
		path = setup_dir,
		type = "file",
		limit = math.huge,
	})

	for _, file in ipairs(setup_files) do
		local relative_path = file:gsub("^" .. vim.pesc(setup_dir .. "/"), "")
		local module = relative_path:gsub("%.lua$", ""):gsub("/", ".")
		local full_module = "setup." .. module

		local ok, err = pcall(require, full_module)
		if not ok then
			vim.notify("Error loading setup file: " .. full_module .. "\n" .. err, vim.log.levels.ERROR)
		end
	end
end

load_setup()
